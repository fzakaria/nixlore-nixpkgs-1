From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miriway: unstable-2024-01-01 -> unstable-2024-01-19
Date: Sat, 20 Jan 2024 15:47:07 +0000
Message-ID: <282215.c1902140826@nixpkgs.nixlore.dev>
In-Reply-To: <282215@nixpkgs.nixlore.dev>
References: <282215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282215#issuecomment-1902140826
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same on master:
```
machine: sending key 'ctrl-alt-a'
(finished: sending key 'ctrl-alt-a', in 0.01 seconds)
machine: waiting for alice@machine to appear on screen
machine # [   24.389387] xsession[1072]: [2024-01-20 04:45:49.143259] < - debug - > miral: Restoring sigmask
machine # [   24.424923] xsession[1072]: Ignoring invalid CLI option 'window.startup_mode=maximized': TOML parse error at line 1, column 21
machine # [   24.430776] xsession[1072]:   |
machine # [   24.433229] xsession[1072]: 1 | window.startup_mode=maximized
machine # [   24.440195] xsession[1072]:   |                     ^
machine # [   24.440969] xsession[1072]: invalid string
machine # [   24.441584] xsession[1072]: expected `"`, `'`
machine # [   24.442282] xsession[1072]: Error: Os(OsError { line: 81, file: "/build/alacritty-0.13.1-vendor.tar.gz/winit/src/platform_impl/linux/wayland/event_loop/mod.rs", error: WaylandError(Connection(NoCompositor)) })
```
2 issues with newer alacritty:

1. `Ignoring invalid CLI option 'window.startup_mode=maximized': TOML parse error` … `invalid string` … `expected ´"´, ´'´`
  #277316 changed the config format from YAML to TOML, need to adjust the `--option` switch in the test
2. `Error: Os(OsError { line: 81, file: "/build/alacritty-0.13.1-vendor.tar.gz/winit/src/platform_impl/linux/wayland/event_loop/mod.rs", error: WaylandError(Connection(NoCompositor)) })`
  New winit doesn't like invalid `WAYLAND_DISPLAY` value, need to set it to empty instead. Same as #279134
