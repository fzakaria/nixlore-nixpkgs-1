From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: enabled wayland support
Date: Fri, 03 May 2024 22:38:30 +0000
Message-ID: <301944.c2093848714@nixpkgs.nixlore.dev>
In-Reply-To: <301944@nixpkgs.nixlore.dev>
References: <301944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301944#issuecomment-2093848714
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, that does not work. running the patchelf command also results in no wayland on path.

seems like you have something misconfigured. verified
```
$ nix-build --expr 'with import ./.{}; warp-terminal.override { waylandSupport = true; }' && patchelf --print-rpath result/opt/warpdotdev/warp-terminal/warp|xargs -d : -n 1|grep wayland
/nix/store/n7rclb2l3a1g3jqna0kzs70l8w3hi0bz-warp-terminal-0.2024.04.23.08.01.stable_03
/nix/store/19idnjxghxxzwmh2hrzs5j3vxw7czyza-wayland-1.22.0/lib
```
and
```
$ nix-build --expr 'with import ./. { overlays = [ (a: b: { warp-terminal = b.warp-terminal.override { waylandSupport = true; }; }) ]; }; warp-terminal' && patchelf --print-rpath result/opt/warpdotdev/warp-terminal/warp|xargs -d : -n 1|grep wayland
/nix/store/n7rclb2l3a1g3jqna0kzs70l8w3hi0bz-warp-terminal-0.2024.04.23.08.01.stable_03
/nix/store/19idnjxghxxzwmh2hrzs5j3vxw7czyza-wayland-1.22.0/lib
```
as well as:
```
$ echo 'self: super: { warp-terminal = super.warp-terminal.override {  waylandSupport = true; }; }' > ~/.config/nixpkgs/overlays/warp-terminal.nix
$ nix-build -A warp-terminal && patchelf --print-rpath result/opt/warpdotdev/warp-terminal/warp|xargs -d : -n 1|grep wayland
/nix/store/n7rclb2l3a1g3jqna0kzs70l8w3hi0bz-warp-terminal-0.2024.04.23.08.01.stable_03
/nix/store/19idnjxghxxzwmh2hrzs5j3vxw7czyza-wayland-1.22.0/lib
```
work on master

and
```
$ nix-build -I nixpkgs=channel:nixpkgs-unstable  --expr '(import <nixpkgs> { overlays = [ (a: b: { warp-terminal = b.warp-terminal.override { waylandSupport = true; }; }) ]; }).warp-terminal' && patchelf --print-rpath result/opt/warpdotdev/warp-terminal/warp|xargs -d : -n 1|grep wayland
/nix/store/r9p9hal5shq893y9qzfm6qvasi16zzhx-warp-terminal-0.2024.04.16.08.02.stable_00
/nix/store/vsndcp99h2bzbckf75d7f0fgzwvg4ab8-wayland-1.22.0/lib
```
on the unstable channel
