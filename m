From: "aldrenean" <aldrenean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Sun, 27 Oct 2024 23:08:06 +0000
Message-ID: <351516.c2440210922@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-2440210922
X-GitHub-Login: aldrenean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running without capSysNice, I get the following relevant output in the console: 

`wlserver: Running compositor on wayland display 'gamescope-0'`
`wlserver: [backend/headless/backend.c:17] Starting headless backend`
`wlserver: Successfully initialized libei for input emulation!`
`wlserver: [xwayland/sockets.c:64] Failed to bind socket @/tmp/.X11-unix/X0: Address already in use`
`wlserver: [xwayland/sockets.c:64] Failed to bind socket @/tmp/.X11-unix/X1: Address already in use`
`wlserver: [xwayland/server.c:107] Starting Xwayland on :2`
`ERROR: ld.so: object '/home/aldrenean/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.`
`Xwayland: symbol lookup error: /nix/store/h8x5zjpgicr5y1qd7qv917vq1pi37401-libkrb5-1.21.3/lib/libcom_err.so.3: undefined symbol: k5_os_mutex_destroy, version krb5support_0_MIT`
`wlserver: [xwayland/server.c:269] Xwayland startup failed, not setting up xwm`

Steam says the game is running but the only process I can see is the full gamescope command expanded to include the calls to steam-launch-wrapper, reaper, etc., which needs to be manually killed -- clicking Stop in Steam has worked a couple times but generally it hangs in "stopping" indefinitely.
