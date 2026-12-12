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

For your info: I have not re-encountered this issue since 2024. However, I asked opencode2  (LLM Hy4 flash free) to analyse what had gone wrong in 2024. This is the analysis given by LLM Hy4 flash free (High thinking level).   Verdict:
It was not a Nix sandbox failure. The build sandboxes worked perfectly. The collision happened at runtime, through three things the sandbox does not isolate: $HOME state, a shared mount namespace, and a C plugin loaded by a C browser engine.
The chain, from the sources as of 2024-03-24:
eid-nssdb add
  → modutil writes an absolute path into ~/.pki/nssdb/pkcs11.txt
      library=/run/current-system/sw/lib/libbeidpkcs11.so
  → Steam's CEF-based steamwebhelper starts inside bwrap
  → Steam runtime's libnss3 reads that same ~/.pki/nssdb
  → dlopen() of the eID PKCS#11 module inside steamwebhelper
  → C++ exception (or NULL deref) inside libbeidpkcs11.so escapes its C ABI
  → abort() / SIGABRT (signal 6)
  → Steam's supervisor restarts webhelper; the NSS DB is unchanged
  → restart loop, startcount 9, 10, 11 …
The 2024-03-24 sources
I pinned nixpkgs to 9c48b89b70a53ba783fc0549abb8c322ed2d3298 (2024-03-24 23:48 UTC).
eid-mw side (pkgs/tools/security/eid-mw/, version 5.1.16):
- eid-nssdb.in:6 hardcodes libfile="/run/current-system/sw/lib/libbeidpkcs11.so", and add runs modutil -dbdir "sql:$HOME/.pki/nssdb" -add "Belgium eID" -libfile ....
- Atemu's reaction in issue #298662: "That's... terrible. The package appears to be ancient… It should not rely on any globally-installed shared library; that breaks just about every design decision in Nix."
- Upstream Fedict/eid-mw@v5.1.16: cardcomm/pkcs11/src/general.c defines CK_RV C_Initialize() with no try/catch; it calls log_init(), which calls eidmw_config_get_log_level() in pkcs11log.c. common/configuration.cpp throws CMWEXCEPTION(EIDMW_CONF) on missing config keys via GetStringInt() / GetLong(), and common/logbase.cpp:initFromConfig() performs six such lookups. There is also a genuine bug in CConfig::Init(): when HOME is unset it does if (ppw != NULL) throw CMWEXCEPTION(EIDMW_CONF); — i.e. it throws when getpwuid_r() succeeds.
- eid-mw maintainer chvp (2024-04-12, issue comment): "eid-mw uses C++ exceptions to handle when things are not found during configuration lookups… What I can't figure out though, is why the exceptions are not getting caught (at least, that's what the stack trace leads me to believe)." On 2024-03-28 he confirmed reproduction after running eid-nssdb add.
Steam side (pkgs/games/steam/, nixpkgs 2024-03-24):
- steam.nix is only the 1.0.0.74 bootstrapper; the actual client comes from Valve at runtime — so the failing CEF/NSS code was not in the nixpkgs closure at all.
- fhsenv.nix puts nspr, nss, nssTools, libpcsclite-adjacent libs and the Steam runtime libraries into the FHS env, and sets LD_LIBRARY_PATH=/lib64:/lib32:/steamrt/....
- pkgs/build-support/build-fhsenv-bubblewrap/default.nix is the decisive piece. It builds ignored=(/nix /dev /proc /etc ${privateTmp ? "/tmp"}) and then:
for dir in /*; do
  if [[ -d "$dir" ]] && [[ ! "${ignored[@]}" =~ "$dir" ]]; then
    auto_mounts+=(--bind "$dir" "$dir")
  fi
done
/run and /home are not in ignored, so the entire host /run (including /run/current-system/sw/lib/… → /nix/store/…-eid-mw-5.1.16/lib/libbeidpkcs11.so, with /nix ro-bound) and the user's $HOME/.pki/nssdb are visible inside the container.
Valve's smcv said exactly this in steam-runtime#667 (2024-05-03): on ordinary distributions the container's /usr is isolated from the host's /usr, so the path in pkcs11.txt does not resolve; "Because of some technical details of how NixOS works, this level of isolation is not feasible there, and instead we have a 'leakier' container environment where /run/current-system/sw/lib ends up shared between host and container."
Why the crash and the loop
Your coredump (same issue text) shows Signal: 6 (ABRT), abort() at frame #2, steamwebhelper + 0x63a9ac at #3, and libbeidpkcs11.so + 0x22d40 at #5. An uncaught C++ exception crossing a extern "C" PKCS#11 entry point calls std::terminate → abort; Valve also described it as a NULL pointer dereference. Both are consistent with the frames.
The restart loop has nothing to do with eid-mw being restarted: the NSS DB entry is persistent state, so every fresh steamwebhelper process reads the same pkcs11.txt, loads the same module, and aborts again. Your log shows webhelper relaunched every ~15 s with startcount climbing to 10. The intermittent login screen is the window before NSS initializes TLS for the login request.
Why nobody could fix it then
- NixOS/Steam maintainers: Atemu could not explain how Steam discovered the global path (LD_LIBRARY_PATH inside steam-run had no /run/current-system/sw/lib — it came from the bwrap auto-mount, not from an env var). His proposed extraBwrapArgs = ["--tmpfs /run/current-system/sw/lib/"] failed with bwrap: Can't mkdir parents because the path was not present in that mount layout.
- eid-mw maintainers: chvp reproduced it but could not identify why the C++ exceptions were uncaught. Upstream yoe said the stack trace had no debug symbols for libbeidpkcs11.so, so "this bug [is not] actionable for us" without a symbolized backtrace.
- Valve: could not remove libnss3 — CEF requires it — and could not replace it with OpenSSL (different interfaces). They suggested masking ~/.pki/nssdb or /run/current-system/sw/lib inside the container.
- The interaction lived in mutable state outside the Nix store (~/.pki/nssdb, ~/.local/share/Steam) and in Valve's runtime, so neither Hydra reproducibility nor package-level isolation could catch it. Your remark that "reproducible builds mean reproducible bugs" was right about the configuration, but the decisive inputs were runtime state.
Why your workarounds worked
- eid-nssdb remove / rm -rf ~/.pki deleted the pkcs11.txt line → nothing for NSS to dlopen → no crash, but no Chromium/Brave eID support.
- Swapping libbeidpkcs11.so for opensc-pkcs11.so in pkcs11.txt kept the PKCS#11 mechanism but loaded a module that did not abort (you verified login to www.cm.be).
- rm -rf ~/.local/share/Steam forced a fresh client/runtime download; the crash disappeared even with libbeidpkcs11.so still registered — so the old Steam tree's specific CEF/NSS build was also part of the trigger. The issue was closed as "completed" by you on 2024-05-13, not by a landed code fix.
Skipped: a symbolized backtrace of the 2024 core dump (not available here), so the exact throw site in libbeidpkcs11.so remains inference from chvp's analysis. Risk: a later eid-mw/CEF version may have changed the failure mode; none of that was verified against current packages.
