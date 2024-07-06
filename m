From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee: should not depend on broken nvidia_11_legacy390
Date: Sat, 06 Jul 2024 15:46:28 +0000
Message-ID: <319838.c2211801900@nixpkgs.nixlore.dev>
In-Reply-To: <319838@nixpkgs.nixlore.dev>
References: <319838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319838#issuecomment-2211801900
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think your problems are caused by incorrect use of `overrideAttrs`.

This line has no effect, as there is no top-level `pkgs.nvidia_x11` attribute.
```diff
-                nvidia_x11 = nvidia_x11_legacy390;
```

`primusLibs` should be `primusLib` (singular)! (That should fail evaluation :thinking: )
And you want to use `override` instead of `overrideAttrs`:
```diff
-                primusLibs = prev.primusLibs.overrideAttrs (old: {
-                  nvidia_x11 = nvidia_x11_legacy390;
-                });
               primusLib = prev.primusLib.override {
                 nvidia_x11 = nvidia_x11_legacy390;
               };
```

Now `bumblebee` gets a bit trickier.
As with primusLib, you need to use `override` here to replace arguments `nvidia_x11`, `extraNvidiaDeviceOptions`, ...
BUT, you also need `overrideAttrs` to change attributes like `nativeBuildInputs` and `CFLAGS`.
```nix
                bumblebee = (prev.bumblebee.override {
                  nvidia_x11_i686 = null;
                  libglvnd_i686 = null;
                  nvidia_x11 = nvidia_x11_legacy390;
                  extraNvidiaDeviceOptions = "BusID \"PCI:1:0:0\"";
                }).overrideAttrs (old: {
                  nativeBuildInputs =
                    old.nativeBuildInputs
                    ++ [
                      pkgs.xorg.xf86inputmouse
                    ];
                  CFLAGS = [
                    "-DX_MODULE_APPENDS=\\\"${xmodules}\\\""
                  ];
                });
```

---

If that still does not work. You can check where nvidia-x11-550 gets included with:
```sh
nix-store --query --referrers /nix/store/0bz2724sqh1xa9qsc0nwdra798h7zzj6-nvidia-x11-550.78.drv
```
