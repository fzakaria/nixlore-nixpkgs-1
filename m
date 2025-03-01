From: "bubblepipe" <bubblepipe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hslinkupper: init at 0.1.0
Date: Sat, 01 Mar 2025 06:39:40 +0000
Message-ID: <385991.c2692015861@nixpkgs.nixlore.dev>
In-Reply-To: <385991@nixpkgs.nixlore.dev>
References: <385991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385991#issuecomment-2692015861
X-GitHub-Login: bubblepipe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package can be build but cannot run properly:
```
$ hslinkupper
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Failed to create GBM device for DRM node: /dev/dri/renderD128: No such file or directory
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Failed to create GBM device for DRM node: /dev/dri/renderD128: No such file or directory
Failed to get GBM device
```
I do have `hardware.graphics.enable` turned on as instructed by the [opengl wiki page](https://nixos.wiki/wiki/OpenGL) and I do not have the file `/run/opengl-driver/lib/gbm/dri_gbm.so` on my system. 

My system information:
```
$ nix-shell -p nix-info --run "nix-info -m"
-B /nix/store/nqb2ns2d1lahnd5ncwmn6k84qfd7vx2k-glibc-2.40-36/lib
/nix/store/sl40191daqb78jf204fgz2lq1xlm8fp5-nix-info
/nix/store/4gk773fqcsv4fh2rfkhs9bgfih86fdq8-gcc-13.3.0-lib
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.713790.2b4230bf03de`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
 
 I’m currently working on resolving this problem and would appreciate any insights.
