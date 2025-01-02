From: "hardfau1t" <hardfau1t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Freecad wayland missing ifcopenshell dependency
Date: Thu, 02 Jan 2025 04:40:20 +0000
Message-ID: <370121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370121
X-GitHub-Login: hardfau1t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
Upon opening BIM workspace, freecad throws error
```
Running the Python command 'BIM_Project' failed:
Traceback (most recent call last):
  File "/nix/store/ffq5vq0vxc5py7id8nkh72vxq6bplid7-freecad-1.0.0/Mod/BIM/bimcommands/BimProject.py", line 49, in Activated
    from nativeifc import ifc_tools
  File "/nix/store/vv9rp0yfw8b8jc9ssg7mgn9xrgrfsyai-shiboken2-5.15.15/lib/python3.11/site-packages/shiboken2/files.dir/shibokensupport/feature.py", line 139, in _import
    return original_import(name, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ffq5vq0vxc5py7id8nkh72vxq6bplid7-freecad-1.0.0/Mod/BIM/nativeifc/ifc_tools.py", line 32, in <module>
    from importers import exportIFC
  File "/nix/store/vv9rp0yfw8b8jc9ssg7mgn9xrgrfsyai-shiboken2-5.15.15/lib/python3.11/site-packages/shiboken2/files.dir/shibokensupport/feature.py", line 139, in _import
    return original_import(name, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ffq5vq0vxc5py7id8nkh72vxq6bplid7-freecad-1.0.0/Mod/BIM/importers/exportIFC.py", line 43, in <module>
    from importers import exportIFCHelper
  File "/nix/store/vv9rp0yfw8b8jc9ssg7mgn9xrgrfsyai-shiboken2-5.15.15/lib/python3.11/site-packages/shiboken2/files.dir/shibokensupport/feature.py", line 139, in _import
    return original_import(name, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ffq5vq0vxc5py7id8nkh72vxq6bplid7-freecad-1.0.0/Mod/BIM/importers/exportIFCHelper.py", line 27, in <module>
    import ifcopenshell
  File "/nix/store/vv9rp0yfw8b8jc9ssg7mgn9xrgrfsyai-shiboken2-5.15.15/lib/python3.11/site-packages/shiboken2/files.dir/shibokensupport/feature.py", line 139, in _import
    return original_import(name, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

No module named 'ifcopenshell'
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Install freecad-wayland
2. launch freecad
3. switch to BIM workspace
4. Create a new file
5. Create new BIM project

## Expected behavior

No error should come

## Screenshots

![image](https://github.com/user-attachments/assets/e9e67231-577d-4f84-b433-d082c37dc065)

## Additional context

I was able to resolve this by overriding buildinputs
```nix
    custom_freecad = pkgs.freecad-wayland.overrideAttrs {
      buildInputs = pkgs.freecad-wayland.buildInputs ++ [ pkgs.python311Packages.ifcopenshell ];
    };
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 24.11 (Vicuna), 24.11.712091.3ffbbdbac056`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@gebner
@AndersonTorres
@srounce

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370121
