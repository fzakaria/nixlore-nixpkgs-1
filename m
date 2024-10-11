From: "joygnu" <joygnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtiofsd: Unable to find a satisfying virtiofsd when starting VM
Date: Fri, 11 Oct 2024 15:29:56 +0000
Message-ID: <347942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347942
X-GitHub-Login: joygnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Issue: Unable to find a satisfying virtiofsd when starting Windows VM

When I add a `virtiofsd` system to my Windows VM and then try to start it, I get the following error:

Error starting domain: operation failed: Unable to find a satisfying virtiofsd

Traceback (most recent call last):
  File "/nix/store/a3ij5xh85j7v07s2w2adgyp4lmhbmzm3-virt-manager-4.1.0/share/virt-manager/virtManager/asyncjob.py", line 72, in cb_wrapper
    callback(asyncjob, *args, **kwargs)
  File "/nix/store/a3ij5xh85j7v07s2w2adgyp4lmhbmzm3-virt-manager-4.1.0/share/virt-manager/virtManager/asyncjob.py", line 108, in tmpcb
    callback(*args, **kwargs)
  File "/nix/store/85fyh54p20h8262dgvqkzcqi5xf7dphk-python3.12-libvirt-10.5.0/lib/python3.12/site-packages/libvirt.py", line 1379, in create
    raise libvirtError('virDomainCreate() failed')
libvirt.libvirtError: operation failed: Unable to find a satisfying virtiofsd

The temporary fix is to add this line in the filesystem XML

 `<binary path="/run/current-system/sw/bin/virtiofsd"/>`

### Steps to Reproduce
1. Add a `virtiofsd` to a Windows VM.
2. Launch the VM.

### Expected Behavior
The VM should boot up normally.

### Additional Context
- **System:** x86_64-linux
- **Host OS:** Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf
- **Multi-user?:** yes
- **Sandbox:** yes
- **Version:** nix-env (Nix) 2.18.8
- **Channels (root):** nixos-23.11
- **Nixpkgs:** /nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source

### Notify Maintainers

@astro

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347942
