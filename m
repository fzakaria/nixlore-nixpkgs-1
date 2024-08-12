From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nvidia: softdep on nvidia-uvm fails with the open driver (breaks CUDA)
Date: Mon, 12 Aug 2024 16:41:52 +0000
Message-ID: <334180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334180
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently, the `nvidia-uvm` module is [lazily loaded](https://github.com/NixOS/nixpkgs/blob/c865becfbe458e3418f217898454d310192a76af/nixos/modules/hardware/video/nvidia.nix#L293) (EDIT: introduced in https://github.com/NixOS/nixpkgs/pull/267335) after the `nvidia` module:

```nix
boot.extraModprobeConfig = ''
  softdep nvidia post: nvidia-uvm
'';
```

This works fine with the closed-source module, but not with the open-source one. I'm currently using the stable 555.58.02, but I remember encountering this issue with the beta 560 drivers as well.

Aside from manually loading the module with `modprobe`, running `nvidia-settings` or `nvidia-bug-report.sh` (possibly other commands as well) makes the module load as reported in https://github.com/NVIDIA/open-gpu-kernel-modules/issues/689

EDIT(SomeoneSerge): There are more reports reproducing the issue in https://github.com/NixOS/nixpkgs/issues/286028

### Steps To Reproduce

1. Enable the open nvidia kernel module with `hardware.nvidia.open = true;`
2. Reboot your machine
3. Try to use an application that uses CUDA (fails)
4. See that `nvidia-uvm` is not loaded:
```sh
$ lsmod | grep nvidia_uvm
$ lsmod | grep nvidia
nvidia_drm            122880  1
nvidia_modeset       1916928  1 nvidia_drm
nvidia_wmi_ec_backlight    12288  0
nvidia              10297344  1 nvidia_modeset
video                  77824  4 nvidia_wmi_ec_backlight,amdgpu,ideapad_laptop,nvidia_modeset
backlight              28672  5 video,nvidia_wmi_ec_backlight,amdgpu,ideapad_laptop,nvidia_modeset
wmi                    32768  5 video,nvidia_wmi_ec_backlight,wmi_bmof,legion_laptop,ideapad_laptop
ecc                    40960  2 ecdh_generic,nvidia
```
5. Run an `nvidia-` command with `sudo`:
```sh
$ sudo nvidia-settings
ERROR: libEGL setup error : libEGL.so.1: cannot open shared object file: No such file or directory

error: XDG_RUNTIME_DIR is invalid or not set in the environment.

(nvidia-settings:4006): GLib-GObject-CRITICAL **: 10:12:56.602: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
```
6. See that `nvidia-uvm` is loaded:
```sh
$ lsmod | grep nvidia_uvm
nvidia_uvm           6815744  0
nvidia              10297344  2 nvidia_uvm,nvidia_modeset
$ lsmod | grep nvidia
nvidia_uvm           6815744  0
nvidia_drm            122880  1
nvidia_modeset       1916928  1 nvidia_drm
nvidia_wmi_ec_backlight    12288  0
nvidia              10297344  2 nvidia_uvm,nvidia_modeset
video                  77824  4 nvidia_wmi_ec_backlight,amdgpu,ideapad_laptop,nvidia_modeset
backlight              28672  5 video,nvidia_wmi_ec_backlight,amdgpu,ideapad_laptop,nvidia_modeset
wmi                    32768  5 video,nvidia_wmi_ec_backlight,wmi_bmof,legion_laptop,ideapad_laptop
ecc                    40960  2 ecdh_generic,nvidia
```
3. Try to use an application that uses CUDA (succeeds)


### Expected behavior
The `nvidia-uvm` module loads automatically after the `nvidia` module.

### Additional context
It's worth noting that `nvidia-uvm` is the only module not in [boot.kernelModules](https://github.com/NixOS/nixpkgs/blob/c865becfbe458e3418f217898454d310192a76af/nixos/modules/hardware/video/nvidia.nix#L575). Adding it there, the module is automatically loaded on startup, as intended.

### Notify maintainers

Pinging those who I think would be most interested in this. Apologies if I'm wrong.

@Kiskae @NickCao @NixOS/cuda-maintainers

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.3-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240809.5e0ca22`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0`
 - nixpkgs: `/nix/store/0jr2kk95c34c0b6yxi75q4fqgb43kqkm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334180
