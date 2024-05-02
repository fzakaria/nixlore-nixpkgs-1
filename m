From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: enabled wayland support
Date: Thu, 02 May 2024 15:11:16 +0000
Message-ID: <301944.c2090775223@nixpkgs.nixlore.dev>
In-Reply-To: <301944@nixpkgs.nixlore.dev>
References: <301944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301944#issuecomment-2090775223
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HirschBerge you want to use `override` not `overrideAttrs` to override the function arguments, as `waylandSupport` is an argument and not an attribute.
```nix
warp-terminal = super.warp-terminal.override {  waylandSupport = true; };
```
and then you should see that `wayland` is in the `rpath` thus making `LD_LIBRARY_PATH` unnecessary.
```
$ patchelf --print-rpath /nix/store/xxxxxx-warp-terminal-xxx/opt/warpdotdev/warp-terminal/warp|xargs -d : -n 1|grep wayland
/nix/store/vsndcp99h2bzbckf75d7f0fgzwvg4ab8-wayland-1.22.0/lib
```
