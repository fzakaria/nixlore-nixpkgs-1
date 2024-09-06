From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Fri, 06 Sep 2024 05:07:33 +0000
Message-ID: <336638.c2333242574@nixpkgs.nixlore.dev>
In-Reply-To: <336638@nixpkgs.nixlore.dev>
References: <336638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336638#issuecomment-2333242574
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It crashes on my machine with `SIGSEGV` or `SIGABRT`.

Wayland:

```console
$ NIXPKGS_ALLOW_UNFREE=1 nix build github:nixos/nixpkgs/pull/336638/head#wemeet --impure --refresh
$ ./result/opt/wemeet/bin/wemeetapp
wemeet:WemeetSatrt
xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
Fontconfig error: "/etc/fonts/fonts.conf", line 5: not well-formed (invalid token)
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
Error in received packet: No such file or directory
Error in received packet: Success
2024-09-06 05:05:19|140127257873088|xnn.XNNHandleMonitor|xnnhandlemonitor.cpp:35||regist handle,type:0 handle:1043125344
2024-09-06 05:05:19|140127257873088|xnn.XNNRTResource|xnnrtresource.cpp:20||the acc thread cnt is 0
2024-09-06 05:05:19|140127257873088|xnn.XNNContext|xnncontext.cpp:99||init xnn context succ
2024-09-06 05:05:19|140127257873088|XNNReg|xnnlayerreg.cpp:866||layer map inited
2024-09-06 05:05:19|140127257873088|xnn.XNNHandleMonitor|xnnhandlemonitor.cpp:35||regist handle,type:0 handle:1043126640
2024-09-06 05:05:19|140127257873088|xnn.XNNRTResource|xnnrtresource.cpp:20||the acc thread cnt is 0
2024-09-06 05:05:19|140127257873088|xnn.XNNContext|xnncontext.cpp:99||init xnn context succ
2024-09-06 05:05:19|140127257873088|XNNReg|xnnlayerreg.cpp:866||layer map inited
2024-09-06 05:05:19|140127257873088|xnn.XNNHandleMonitor|xnnhandlemonitor.cpp:35||regist handle,type:0 handle:1043208928
2024-09-06 05:05:19|140127257873088|xnn.XNNRTResource|xnnrtresource.cpp:20||the acc thread cnt is 0
2024-09-06 05:05:19|140127257873088|xnn.XNNContext|xnncontext.cpp:99||init xnn context succ
fish: Job 1, './result/opt/wemeet/bin/wemeeta…' terminated by signal SIGSEGV (Address boundary error)
```

XWayland:

```console
$ WAYLAND_DISPLAY= ./result/opt/wemeet/bin/wemeetapp
wemeet:WemeetSatrt
Fontconfig error: "/etc/fonts/fonts.conf", line 5: not well-formed (invalid token)
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
fish: Job 1, 'WAYLAND_DISPLAY= ./result/opt/w…' terminated by signal SIGABRT (Abort)
```
