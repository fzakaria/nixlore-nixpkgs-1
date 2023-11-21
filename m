From: "BehradJi" <BehradJi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: usbmuxd.service is broken on nixos-unstable
Date: Tue, 21 Nov 2023 06:29:31 +0000
Message-ID: <268880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268880
X-GitHub-Login: BehradJi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
usbmuxd on nixos-unstable is broken, the `usbmuxd.service` looking for `udevadm` package in `/nix/store/aglgni7yskphxmpdkc8yvah61drjfkqk-systemd-minimal-libs-254.3/bin/udevadm` which is not there.
### Steps To Reproduce
Steps to reproduce the behavior:
1. change from nixos-23.05 to nixos-unstable
2. add `usbmuxd.enable = true`
3. nixos-rebuild switch
4. `usbmuxd.service` failed to start, this is the systemd status:
```
× usbmuxd.service - usbmuxd
     Loaded: loaded (/etc/systemd/system/usbmuxd.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Tue 2023-11-21 09:26:58 +0330; 7min ago
       Docs: man:usbmuxd(8)
    Process: 10235 ExecStartPre=/nix/store/aglgni7yskphxmpdkc8yvah61drjfkqk-systemd-minimal-libs-254.3/bin/udevadm trigger -s usb -a idVendor=05ac (code=exited, status=203/EXEC)
         IP: 0B in, 0B out
        CPU: 1ms

Nov 21 09:26:58 Legion systemd[1]: Starting usbmuxd...
Nov 21 09:26:58 Legion (udevadm)[10235]: usbmuxd.service: Failed to locate executable /nix/store/aglgni7yskphxmpdkc8yvah61drjfkqk-systemd-minimal-libs-254.3/bin/udevadm: No such file or directory
Nov 21 09:26:58 Legion (udevadm)[10235]: usbmuxd.service: Failed at step EXEC spawning /nix/store/aglgni7yskphxmpdkc8yvah61drjfkqk-systemd-minimal-libs-254.3/bin/udevadm: No such file or directory
Nov 21 09:26:58 Legion systemd[1]: usbmuxd.service: Control process exited, code=exited, status=203/EXEC
Nov 21 09:26:58 Legion systemd[1]: usbmuxd.service: Failed with result 'exit-code'.
Nov 21 09:26:58 Legion systemd[1]: Failed to start usbmuxd.

```
### Expected behavior
A clear and concise description of what you expected to happen.
usbmuxd runs without error.
### Additional context
I also tried  `programs.usbmuxd.package = pkgs.usbmuxd2;` with no luck.
This is not happening on nixos-23.05.
### Notify maintainers
@infinisil
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.11 (Tapir), 23.11.20231119.e4ad989`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268880
