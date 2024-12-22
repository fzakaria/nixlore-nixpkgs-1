From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openusd: fix distutils dependency
Date: Sun, 22 Dec 2024 20:29:11 +0000
Message-ID: <367357.c2558588067@nixpkgs.nixlore.dev>
In-Reply-To: <367357@nixpkgs.nixlore.dev>
References: <367357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367357#issuecomment-2558588067
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly enough, it fails when I run the binary in the `nixpkgs-review` output:
```
› results/openusd-x86_64-linux/bin/usdview 
Traceback (most recent call last):
  File "/nix/store/jfzc0vvk016dnzlx15mk0c1jri1di7fp-python3.12-openusd-24.08/bin/..usdview-wrapped-wrapped", line 12, in <module>
    import pxr.Usdviewq as Usdviewq
ModuleNotFoundError: No module named 'pxr.Usdviewq'
› ls results/openusd-x86_64-linux/lib/python3.12/site-packages/pxr/
__init__.py  CameraUtil  Gf    Ndr   PxOsd  SdrGlslfx  Trace  UsdAbc       UsdDraco  UsdImagingGL  UsdMtlx     UsdRender  UsdShaders  UsdUtils  Vt
__pycache__  Garch       Glf   Pcp   Sdf    SdrOsl     Ts     UsdAppUtils  UsdGeom   UsdLux        UsdPhysics  UsdRi      UsdSkel     Usdviewq  Work
Ar           GeomUtil    Kind  Plug  Sdr    Tf         Usd    UsdBakeMtlx  UsdHydra  UsdMedia      UsdProc     UsdShade   UsdUI       UsdVol 
```
However, it works fine if I run the binary directly built from the PR, so I assume it's just a weird python path issue that breaks in the environment?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367357`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- blender
- blender-hip
- blendfarm
- openusd
- python311Packages.openusd
- python312Packages.openusd
