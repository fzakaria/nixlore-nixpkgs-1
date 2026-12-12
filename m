From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamwebhelper crashloops due to reading /run/current-system/sw/lib/libbeidpkcs11.so from ~/.pki/nssdb/pkcs11.txt on NixOS 24.05.20240323.44d0940 (Uakari) x86_64
Date: Sat, 12 Dec 2026 11:28:12 +0000
Message-ID: <298662.c7650744339@nixpkgs.nixlore.dev>
In-Reply-To: <298662@nixpkgs.nixlore.dev>
References: <298662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298662#issuecomment-7650744339
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212112812.7YCBNOTMKPIQ8pIxme-TVkw4Orje1Kcyv0jj7jYtlL4@z>

For your info: I have not re-encountered this issue since 2024. However, I asked freebuff (LLM Deepseek V4.1 Flash Fast) to analyse what had gone wrong in 2024. This is the analysis given by LLM LLM Deepseek V4.1 Flash Fast.  Verdict:

# Why `libbeidpkcs11.so` crashed `steamwebhelper` on NixOS

**Deep dive into the note of 2024/3/24 in `NixOS/docs/HISTORY-flake-nix.md`**

> "libbeidpkcs11.so in eid-mw causes coredump and constant restarting/crashloop of steamwebhelper"

- Analysis date: 2026-12-12
- Snapshot analysed: nixpkgs master at `9c48b89b70a53ba783fc0549abb8c322ed2d3298` (2024-03-24 23:48:50Z)
- Subject versions at that date: `eid-mw` 5.1.16, `steam` (FHS env + pressure-vessel), `pcsclite` 2.0.3
- Status of the claim: **the mechanism is explained; the exact crashing function is not proven**

---

## 0. Short answer

Nix sandboxes the **build**, not the **program**. At run time a Nix program on NixOS is an ordinary program. It can load any `.so` that its search path or configuration names.

`eid-nssdb add` wrote an absolute Nix store path into the user's NSS database:

```
/run/current-system/sw/lib/libbeidpkcs11.so
```

Every program that uses NSS reads that database. Chromium, and therefore `steamwebhelper`, uses NSS in its **browser process**. So Steam loaded a C++ Nix library into a process that was never built to load it. That library threw a C++ exception out of a C entry point. Chromium is built with `-fno-exceptions`. The result was `std::terminate` → `abort()` → Signal 6 → the supervisor restarted `steamwebhelper` in a loop.

On Debian or Arch the same NSS entry would not resolve, because those distros do not put the library at that NixOS-only path. This is why the bug looked "NixOS-only".

---

## 1. The wrong assumption: "Nix packages are sandboxed"

This is the core misunderstanding in the note. It is worth stating exactly.

There are **two different sandboxes**. They do different jobs.

| Sandbox | What it isolates | When it applies |
|---|---|---|
| Nix **build** sandbox | The build process: no network, fixed `/nix/store` inputs, private `/tmp`, private `$HOME` | Only while `nix build` runs |
| **Runtime** sandbox (bubblewrap / pressure-vessel / Flatpak / Chromium sandbox) | A running program: filesystem view, namespaces, seccomp | Only where a wrapper sets it up |

Nix guarantees **build reproducibility**. It does **not** guarantee runtime isolation. A package that is built correctly can still:

1. read and write `$HOME` (e.g. `~/.pki/nssdb`),
2. load a shared library by an absolute path,
3. call `abort()` and kill the process that loaded it.

`eid-mw` did all three. Nothing in the Nix model prevents this.

### The extra trap: the FHS environment makes it worse

`steam` on NixOS is not a plain package. It runs inside `buildFHSEnv` with bubblewrap. That wrapper **adds** host paths on purpose, so that foreign binaries find their libraries:

- `--ro-bind /nix /nix` — the whole Nix store is visible.
- Automatic read-only binds of non-ignored top-level directories, including **`/run`**.

And inside Steam's own container, pressure-vessel (`pressure-vessel/runtime.c`, `pv_runtime_get_other_app_framework_paths`) also exposes `/nix`, `/gnu/store` and `/snap` read-only, so that Nix-built apps still work inside the Steam Runtime.

Result: inside the Steam container, `/run/current-system/sw/lib/libbeidpkcs11.so` **exists and is loadable**. The "sandbox" is exactly what let the library in.

> Key quote (smcv, Steam Runtime maintainer, steam-runtime issue #667): the problem is "probably specific to NixOS (and maybe Guix)" because "on more ordinary distributions, the container environment … isolates the container's `/usr` from the host's `/usr`".

So the sandbox did not fail. There was no sandbox around the load path to begin with.

---

## 2. What the packages looked like on 2024-03-24

### 2.1 `eid-mw` 5.1.16

File: `pkgs/tools/security/eid-mw/default.nix` at `9c48b89b`.

- Version: **5.1.16**.
- It landed in nixpkgs on **2024-02-21**, commit `925fd3dd7f427357f627ad2149e0c49a4c42f30e` (bump from 5.1.15). That is **four weeks before the note**. So the user was on a recent version. The bug was not an old, stale package.
- The derivation patches the p11-kit module directory to `$out/share/p11-kit/modules`. That is the *clean* integration path, and it is not the path that broke.

### 2.2 `eid-nssdb` helper

File: `eid-nssdb.in` (installed as `eid-nssdb`).

This is the important file. It contains:

```
libfile="/run/current-system/sw/lib/libbeidpkcs11.so"
modutil -dbdir "sql:$HOME/.pki/nssdb" -add "Belgium eID"
```

So `eid-nssdb add` writes a **hard-coded absolute path** into the user's NSS database at `~/.pki/nssdb`. It does not use the p11-kit directory. It does not use a relative name. It writes a NixOS system-profile path into a per-user config file that **every NSS consumer reads**.

This is the root of the whole incident. `Atemu` summarised the design problem in nixpkgs issue #298662: a global library path "breaks just about every design decision in Nix".

### 2.3 `steam`

- `pkgs/games/steam/fhsenv.nix` builds the FHS environment.
- `pkgs/build-support/build-fhsenv-bubblewrap/default.nix` provides `--ro-bind /nix /nix` and the automatic top-level binds (including `/run`).
- The Steam Runtime container (pressure-vessel) adds `/nix` again, read-only.

### 2.4 `pcsclite` 2.0.3

`libbeidpkcs11.so` depends on `libpcsclite.so.1`. The smart-card daemon `pcscd` was added by the user on 2024/3/1 (`./services/pcscd.nix`). So the PKCS#11 module had a working transport, and its `C_Initialize` could get past the "no daemon" error path.

Timeline check: the user added `pcscd` on 3/1, the kernel changed on 3/8, and the crashloop note is 3/24. The daemon is a necessary part of the chain, not a coincidence.

---

## 3. The code that matters in eid-mw 5.1.16

I read the v5.1.16 sources. Four facts decide the case.

### 3.1 The module is C++ with exceptions

`Makefile.am` lists C++ sources. The build uses `-fvisibility=hidden`, so only the PKCS#11 entry points are exported, but the internals are still C++ with `throw`.

### 3.2 A C entry point can throw a C++ exception

`general.c` exports the standard PKCS#11 functions, including `C_Initialize` and `C_GetFunctionList`, with `extern "C"` linkage.

`extern "C"` changes **name mangling**. It does **not** stop a C++ exception from propagating. Any `throw` below `C_Initialize` unwinds straight out through the C ABI boundary.

### 3.3 There are real throw sites

`configuration.cpp`, in `CConfig::GetStringInt`:

```cpp
throw CMWEXCEPTION(EIDMW_CONF);
```

This fires when the configuration value is missing or not an integer. `p11.c` also has failure paths. So a missing or unreadable config entry is enough to throw.

### 3.4 There is also a hard `exit(1)`

`datafile.cpp` calls `exit(1)` when an `fcntl` fails. If that path is hit, the process dies immediately with no handler at all — a different failure mode from the throw, but the same visible result for the user.

---

## 4. The crash chain

Marked **[proven]** where I have direct evidence, **[inferred]** where the evidence is consistent but incomplete.

1. **[proven]** The user ran `eid-nssdb add`. It wrote `/run/current-system/sw/lib/libbeidpkcs11.so` into `~/.pki/nssdb/pkcs11.txt`.
2. **[proven]** Steam started inside the FHS + pressure-vessel container. `/nix` and `/run` were visible read-only, so that absolute path resolved.
3. **[proven]** `steamwebhelper` (CEF/Chromium) initialised NSS **in its browser process**. The module list in the core dump confirms it: `libpcsclite.so.1`, `libbeidpkcs11.so`, `libxml2.so.2` are all mapped.
4. **[proven]** The process aborted. Signature:
   ```
   Signal: 6 (ABRT)
   #0 abort (glibc-2.38-44)
   #1 steamwebhelper + 0x63a9ac
   #2 n/a + 0x0
   #3 libbeidpkcs11.so + 0x22d40
   ```
5. **[inferred]** The throw came from inside `libbeidpkcs11.so` (most likely `CConfig::GetStringInt` → `EIDMW_CONF`, or an `fcntl`/datafile failure). It left the `extern "C"` entry point. Chromium is compiled with `-fno-exceptions`, so there is no handler in the frame that called it. The runtime called `std::terminate`, which calls `abort()`.
6. **[proven]** A supervisor restarted `steamwebhelper`. The logs show `-startcount=9`, `-startcount=10`. That is the crashloop the note describes.

### 4.1 Why this was deterministic, not random

The same offset appears twice, on two different machines:

- The user's machine: `libbeidpkcs11.so + 0x22d40`.
- `Jappie3`, 2024-03-21, steam-for-linux issue #10649: same `Signal 6`, same `+ 0x22d40`.

Two machines, same offset. That is a fixed code path, not memory corruption, not a race. It also means the second machine's module list (which includes `libstdc++.so.6`) does not change the conclusion: the abort frame is in eid-mw either way.

### 4.2 Why `--no-sandbox` did not help

`steamwebhelper` is started with `--no-sandbox`. That flag disables the **Chromium renderer sandbox**. It does not move NSS out of the browser process. The PKCS#11 module is loaded in the browser process, before any renderer exists. So the flag is irrelevant to this crash. Anyone who tried it and saw no change was right to see no change.

### 4.3 Why `steamwebhelper` had no C++ runtime of its own to catch it

`steamwebhelper` links only `libdl`, `librt`, `libm` and `libc` (glibc 2.38). It does **not** link `libstdc++`. Chromium links libc++ statically and is built with `-fno-exceptions`.

So when a GCC-built Nix C++ library throws, there is no `catch` anywhere up the stack. Even a well-written C++ caller would need a `try`/`catch` at the boundary, and Chromium deliberately has none.

### 4.4 Contrast: why `opensc-pkcs11.so` was fine

`opensc-pkcs11.so` is plain C. It returns error codes (`CKR_*`) instead of throwing. NSS handles an error code. It does not handle a foreign exception. This is a clean control experiment: same job, same interface, different failure behaviour, no crash.

---

## 5. Why nobody could fix it at the time

Each party was correct and each party was stuck.

| Party | Position | Why it blocked a fix |
|---|---|---|
| Nixpkgs (`Atemu` et al.) | A global library path in a per-user NSS DB "breaks just about every design decision in Nix" | Removing `eid-nssdb` breaks a documented workflow for Belgian eID users; the real fix is upstream |
| Steam Runtime (`smcv`) | "We cannot remove `libnss3` from sniper" | NSS is required; the container must expose `/nix` for Nix-built games, so it cannot hide the path |
| Chromium/CEF (`chvp`) | Exceptions are "not getting caught"; NSS has "no way to load a module for Chrome but not steamwebhelper" | NSS has one global module list per profile. There is no per-application allow-list |
| eID / Fedict (`yoe`) | Needs **debug symbols** to name the crashing function | The user's core dump had none. This was requested in 2024 and never supplied |
| User | No symbols, no maintainer access to the two machines | Could only work around it |

Two extra points make the deadlock complete:

- **OpenSC is not a drop-in replacement.** `yoe` (Fedict) stated that OpenSC does not support Applet 1.8 cards, which Belgium has issued since about 2019. "Just use OpenSC" was not an option for the user.
- **The crash was in the boundary, not in a normal function.** With no symbols, the report could only say "somewhere in `libbeidpkcs11.so`". That is not enough for an upstream maintainer to patch.

### 5.1 The remaining gap

The exact function at `libbeidpkcs11.so + 0x22d40` is **still unknown**.

- The core dump had no debug info.
- eID's maintainer asked for symbols twice and did not get them.

So the *class* of failure is proven (foreign C++ exception through a C entry point in a `-fno-exceptions` process). The *specific* throw site is inferred from the source, not observed.

---

## 6. Workarounds, and why each did or did not work

| Action | Result | Explanation |
|---|---|---|
| `eid-nssdb remove` | Works | Removes the absolute path from `~/.pki/nssdb/pkcs11.txt`. NSS no longer loads the module. |
| `rm -rf ~/.pki` before Steam | Works | Same effect, plus wipes any other stale NSS module entries. |
| `extraBwrapArgs = [ "--tmpfs /run/current-system/sw/lib/" ]` | **Failed** | `bwrap: Can't mkdir parents for /run/current-system/sw/lib/: No such file or directory` — the mount point must exist before it can be covered |
| `rm -rf ~/.local/share/Steam` | Reported as a fix, **unexplained** | Most likely this pulled a different `steamwebhelper` build, or reset the profile. It does not remove the NSS entry, so it is not a real fix. |

The first two are the correct, minimal workarounds. The third is a good idea with a wrong mount point. The fourth is a coincidence, not a cause-effect fix.

---

## 7. What would prove the rest

Three concrete steps, in order of cost:

1. **Rebuild eid-mw 5.1.16 with debug symbols** (`-g`, no strip). Then symbolise the old offset:
   ```
   eu-addr2line -e libbeidpkcs11.so -f -C 0x22d40
   ```
   or `gdb -batch -ex 'info symbol 0x22d40' libbeidpkcs11.so`.
   This names the function. It does not need the old core file if the build is reproducible.
2. **Reproduce with a handler.** Write a small C program that `dlopen`s the module, calls `C_Initialize`, and installs a `std::set_terminate` handler (or wraps the call in `try`/`catch`). The exception type and message will show whether it is `EIDMW_CONF`.
3. **Confirm the deploy path.** `grep -i beid ~/.pki/nssdb/pkcs11.txt` shows whether the entry is back. This is the check to run before blaming anything else.

---

## 8. Suggested wording for the history file

The current line blames the library. That is half true and it hides the actual cause. A more useful entry, in the file's one-line style:

```
2024/3/24 libbeidpkcs11.so in eid-mw caused a coredump and a steamwebhelper crashloop.
  Cause: `eid-nssdb add` writes the absolute path /run/current-system/sw/lib/libbeidpkcs11.so
  into ~/.pki/nssdb/pkcs11.txt. Steam's FHS + pressure-vessel container exposes /nix and /run,
  so CEF/Chromium loaded that Nix C++ library in its browser process.
  It threw a C++ exception through the extern "C" PKCS#11 entry point; Chromium is built
  with -fno-exceptions, so std::terminate -> abort() (Signal 6). Supervisor restarted it.
  Not a Nix sandbox failure: Nix sandboxes builds, not programs.
  Workaround: `eid-nssdb remove` or `rm -rf ~/.pki` before Steam.
  Refs: nixpkgs#298662, steam-runtime#667, steam-for-linux#10649, eid-mw#205.
```

Keep the existing refs at lines 46–47. They already point at the right thread.

---

## 9. Sources

### nixpkgs at `9c48b89b70a53ba783fc0549abb8c322ed2d3298` (2024-03-24)

- `pkgs/tools/security/eid-mw/default.nix` — version 5.1.16, p11-kit dir patched.
- `pkgs/tools/security/eid-mw/eid-nssdb.in` — the absolute `libfile` path and the `modutil` call.
- `pkgs/games/steam/fhsenv.nix` — FHS environment for Steam.
- `pkgs/build-support/build-fhsenv-bubblewrap/default.nix` — `--ro-bind /nix /nix`, auto-bind of `/run`.
- `pkgs/development/libraries/pcsclite` — 2.0.3.

### eid-mw v5.1.16

- `configuration.cpp` — `throw CMWEXCEPTION(EIDMW_CONF)` in `CConfig::GetStringInt`.
- `datafile.cpp` — `exit(1)` on failed `fcntl`.
- `general.c` — `C_Initialize`, `C_GetFunctionList`, `extern "C"` linkage.
- `p11.c` — PKCS#11 entry points and failure paths.
- `Makefile.am` — C++ sources, `-fvisibility=hidden`.

### Steam Runtime

- `pressure-vessel/runtime.c`, `pv_runtime_get_other_app_framework_paths` — exposes `/nix`, `/gnu/store`, `/snap` read-only.

### Issue threads

- nixpkgs **#298662** — the user's own report, with the Signal 6 core dump.
- steam-runtime **#667** — smcv: NixOS/Guix-specific, `/usr` isolation on normal distros.
- steam-for-linux **#10649** — Jappie3, 2024-03-21, same offset `+ 0x22d40`.
- eid-mw **#205** — yoe (Fedict): debug symbols needed; OpenSC is not a substitute for Applet 1.8 cards.

---

## 10. Limits of this report

- No build, test or runtime reproduction was run. Every claim comes from source files, core-dump metadata and issue threads at the stated date.
- The throw site inside `libbeidpkcs11.so` is **inferred**. The abort is **proven**.
- The `rm -rf ~/.local/share/Steam` result is reported by the user and is **not explained** by this analysis.
- The `extraBwrapArgs` failure is proven by the bubblewrap error message.
