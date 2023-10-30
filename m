From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libvirt hooks don't update their respective symlinks
Date: Mon, 30 Oct 2023 08:27:14 +0000
Message-ID: <264316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264316
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Libvirt hooks do not update.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add a libvirt hook (#232250)
2. `nixos-rebuild switch` to apply the hook
3. Update script
4. `nixos-rebuild switch` to update the hook
5. The hook in `/var/lib/libvirt/hooks/qemu.d/` still points to the wrong script. It needs to be updated manually.

### Expected behavior
When a change in a libvirt hook script is detected the symlink in the `/var/lib/libvirt/hooks` folder/subfolder is updated.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
```console
[user@nixos:~/Desktop]$ sudo nano /etc/nixos/libvirt_gpu_hook_handler.sh 

[user@nixos:~/Desktop]$ ls /nix/store/ | grep libvirt_gpu_hook
9s7hi33jnvn1fkjj5ijyqfir21mr1j3g-libvirt_gpu_hook_handler.sh
ffy7fmaar4h1avyrdm7fcirx0wq0v1z0-libvirt_gpu_hook_handler.sh
y1zb2vz22qx09hz6nq8m7qsm75dqy0dq-libvirt_gpu_hook_handler.sh

[user@nixos:~/Desktop]$ sudo nixos-rebuild switch
[...]
[user@nixos:~/Desktop]$ ls /nix/store/ | grep libvirt_gpu_hook
2x6cnfz1mrrxf66vjfsyf3vn4s3bb5yr-libvirt_gpu_hook_handler.sh
9s7hi33jnvn1fkjj5ijyqfir21mr1j3g-libvirt_gpu_hook_handler.sh
ffy7fmaar4h1avyrdm7fcirx0wq0v1z0-libvirt_gpu_hook_handler.sh
y1zb2vz22qx09hz6nq8m7qsm75dqy0dq-libvirt_gpu_hook_handler.sh
[user@nixos:~/Desktop]$ ls -ahl /var/lib/libvirt/hooks/qemu.d/gpu_handler 
lrwxrwxrwx 1 root root 71 30. Okt 12:44 /var/lib/libvirt/hooks/qemu.d/gpu_handler -> /nix/store/9s7hi33jnvn1fkjj5ijyqfir21mr1j3g-libvirt_gpu_hook_handler.sh
```
So this means I have to manually do the following after every script change:
```console
[user@nixos:~/Desktop]$ sudo rm /var/lib/libvirt/hooks/qemu.d/gpu_handler

[user@nixos:~/Desktop]$ sudo ln -s /nix/store/2x6cnfz1mrrxf66vjfsyf3vn4s3bb5yr-libvirt_gpu_hook_handler.sh /var/lib/libvirt/hooks/qemu.d/gpu_handler

[user@nixos:~/Desktop]$ ls -ahl /var/lib/libvirt/hooks/qemu.d/gpu_handler 
lrwxrwxrwx 1 root root 71 30. Okt 13:21 /var/lib/libvirt/hooks/qemu.d/gpu_handler -> /nix/store/2x6cnfz1mrrxf66vjfsyf3vn4s3bb5yr-libvirt_gpu_hook_handler.sh
```
### Notify maintainers

@fpletz
@globin
@lovesegfault

(as per https://search.nixos.org/packages?channel=unstable&show=libvirt&from=0&size=50&sort=relevance&type=packages&query=libvirt)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.11 (Tapir), 23.11pre541036.63678e9f3d3a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264316
