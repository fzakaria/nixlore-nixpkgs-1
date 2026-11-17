From: "italopaesano" <italopaesano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustdesk's headless mode.
Date: Tue, 17 Nov 2026 10:29:05 +0000
Message-ID: <323554.c6945432152@nixpkgs.nixlore.dev>
In-Reply-To: <323554@nixpkgs.nixlore.dev>
References: <323554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323554#issuecomment-6945432152
X-GitHub-Login: italopaesano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two gotchas for anyone running the controlled side from a hand-written unit, as
in the snippets above. Both measured on x86_64-linux with rustdesk 1.5.0 on X11;
both bite silently.

### 1. Audio capture gets a 2-second buffer

Upstream's own `res/rustdesk.service` (unchanged in 1.5.0 and 1.5.3) carries:
```
Environment="PULSE_LATENCY_MSEC=60" "PIPEWIRE_LATENCY=1024/48000"
```
A hand-written unit that omits it leaves the capture stream on the PulseAudio
default, which under PipeWire is `pulse.default.frag = 96000/48000`, i.e. two
seconds. Reading `node.latency` of the capture stream (`pactl list
source-outputs`) while recording from the monitor source:
```
                                              node.latency       ms
  no variable                                 88200/44100      2000
  PULSE_LATENCY_MSEC=60                        2646/44100        60
  PIPEWIRE_LATENCY=1024/48000                 88200/44100      2000   <-- no effect
  PULSE_LATENCY_MSEC=20                         882/44100        20
```
Two things worth knowing:

- `PIPEWIRE_LATENCY` does nothing on this path. It is honoured by native
  PipeWire clients, and rustdesk's capture goes through the PulseAudio
  emulation. Upstream sets it, but for its own capture it is inert.
- A per-application `pulse.rules` drop-in (matching `application.name =
  "RustDesk"`, which is what `APP_NAME` resolves to) is an alternative that also
  covers the playback side — useful because a *viewer* started from the desktop
  inherits no unit environment. But `PULSE_LATENCY_MSEC` **overrides** it: with
  the rule in place, adding upstream's value of 60 raised capture latency from
  21 ms back to 60 ms. Worth knowing before combining the two.

### 2. On X11, all mouse input is silently dropped

Not specific to hand-written units, but it hits the same people. Since 1.5.0
upstream loads `libxdo` with `dlopen` by bare soname
(`[patch.crates-io] libxdo-sys = { path = "libs/libxdo-sys-stub" }`), so nothing
links it and its directory never reaches the loader's search path. On X11 all
four mouse entry points in `libs/enigo/src/linux/nix_impl.rs` route exclusively
through xdo, so pointer movement, clicks and dragging are all dropped. The
keyboard survives because it tries the `tfc` crate (XTEST) first. Wayland
sessions are not affected: they take the uinput / RDP-input path instead, which
never touches xdo.

At the default log level the only trace is these three lines, near the start of
the agent log — the two `WARN` ones are the easiest to search for:
```
WARN [src/platform/linux.rs:296]            Failed to create xdo context, xdo functions will be disabled
WARN [libs/enigo/src/linux/xdo.rs:98]       Failed to create xdo context, xdo functions will be disabled
INFO [libs/libxdo-sys-stub/src/lib.rs:254]  libxdo-sys libxdo not found, xdo functions will be disabled
```
When it works they become `xdo context created successfully` and
`libxdo-sys Loaded libxdo.so.4`.

#589424 proposes a one-line fix for the package; it is not merged yet. In the
meantime, a unit-level workaround:
```nix
systemd.services.<your-agent>.environment.LD_LIBRARY_PATH = "${pkgs.xdotool}/lib";
```
This works because the package's wrapper uses `makeWrapper --prefix`, so an
existing value is preserved. Note it does **not** help if you run
`rustdesk --service`: that re-execs `--server` through
`sudo -u <user> $(current_exe)`, which bypasses the wrapper, and `sudo` strips
`LD_LIBRARY_PATH` anyway. Running `--server` directly as the session user avoids
both problems.

### If a module does land

Both of the above are things a `services.rustdesk` module would need to get
right: the `Environment=` line upstream ships, and running `--server` as the
session user rather than going through `--service`.

### Disclosure

Per the [automation/AI policy]: this comment was produced with Claude Code
(claude-opus-5). Every number above was measured on my own machine and checked
against the generated artefacts; I reviewed the content and am accountable for it.

[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
