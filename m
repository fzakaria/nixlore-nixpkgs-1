From: "danielgafni" <danielgafni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warp-terminal crash after execution
Date: Fri, 23 May 2025 22:33:32 +0000
Message-ID: <336434.c2905946113@nixpkgs.nixlore.dev>
In-Reply-To: <336434@nixpkgs.nixlore.dev>
References: <336434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336434#issuecomment-2905946113
X-GitHub-Login: danielgafni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`warp-terminal-v0.2025.05.07.08.12.stable_02-1` doesn't work on Wayland (Hyprland) for me:
```shell
› WARP_ENABLE_WAYLAND=1 RUST_BACKTRACE=full warp-terminal
01:33:04 [INFO] Spawning terminal server process...

thread 'main' panicked at /home/runner/work/warp-internal/warp-internal/ui/src/windowing/winit/app.rs:169:14:
should be able to create event loop: Os(OsError { line: 81, file: "/home/runner/.cargo/git/checkouts/winit-c765dfcd1a6e8925/dce1fa3/src/platform_impl/linux/wayland/event_loop/mod.rs", error: WaylandError(Connection(NoWaylandLib)) })
stack backtrace:
   0:     0x562f669beec0 - <unknown>
   1:     0x562f65ea9cc3 - <unknown>
   2:     0x562f669b9b43 - <unknown>
   3:     0x562f669bed22 - <unknown>
   4:     0x562f669c0756 - <unknown>
   5:     0x562f669c05f0 - <unknown>
   6:     0x562f669c1162 - <unknown>
   7:     0x562f669c0f2a - <unknown>
   8:     0x562f669bf3a9 - <unknown>
   9:     0x562f669c0bcd - <unknown>
  10:     0x562f6597b0a0 - <unknown>
  11:     0x562f6597b4d6 - <unknown>
  12:     0x562f6817471d - <unknown>
  13:     0x562f67c7aeb5 - <unknown>
  14:     0x562f67c7a092 - <unknown>
  15:     0x562f6698aa23 - <unknown>
  16:     0x562f6698aa3d - <unknown>
  17:     0x562f669b07f1 - <unknown>
  18:     0x562f6698b2ec - <unknown>
  19:     0x7fd64902a47e - __libc_start_call_main
  20:     0x7fd64902a539 - __libc_start_main_impl
  21:     0x562f65ac5f2e - <unknown>
  22:                0x0 - <unknown>
01:33:04 [INFO] Received empty message; assuming the connection has been closed.
```
