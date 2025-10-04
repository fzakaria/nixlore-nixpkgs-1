From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot remount /etc while rebuilding with `etc.overlay` enabled
Date: Sat, 04 Oct 2025 04:06:35 +0000
Message-ID: <303262.c3367864475@nixpkgs.nixlore.dev>
In-Reply-To: <303262@nixpkgs.nixlore.dev>
References: <303262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303262#issuecomment-3367864475
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started to experience the same problem just today, for no particular reason I can think of. It had been working flawlessly for months :/ 

The error message and dmesg is identical to what already posted.

```
> Activating configuration
Please touch the FIDO authenticator.
activating the configuration...
mount: /run/nixos-etc.RSFsAFiIn2: overlay already mounted on /etc.
       dmesg(1) may have more information after failed mount system call.
touch: cannot touch '/run/nixos-etc.RSFsAFiIn2/ssh/ssh_host_ed25519_key.pub': No such file or directory
mount: /run/nixos-etc.RSFsAFiIn2/ssh/ssh_host_ed25519_key.pub: mount point does not exist.
       dmesg(1) may have more information after failed mount system call.
touch: cannot touch '/run/nixos-etc.RSFsAFiIn2/ssh/ssh_host_rsa_key': No such file or directory
mount: /run/nixos-etc.RSFsAFiIn2/ssh/ssh_host_rsa_key: mount point does not exist.
       dmesg(1) may have more information after failed mount system call.
touch: cannot touch '/run/nixos-etc.RSFsAFiIn2/ssh/ssh_host_ed25519_key': No such file or directory
mount: /run/nixos-etc.RSFsAFiIn2/ssh/ssh_host_ed25519_key: mount point does not exist.
       dmesg(1) may have more information after failed mount system call.
touch: cannot touch '/run/nixos-etc.RSFsAFiIn2/ssh/ssh_host_rsa_key.pub': No such file or directory
mount: /run/nixos-etc.RSFsAFiIn2/ssh/ssh_host_rsa_key.pub: mount point does not exist.
       dmesg(1) may have more information after failed mount system call.
Moving mount
Mounting beneath top mount
Invalid argument | move-mount.c: 554: main: move_mount
rmdir: failed to remove '/run/nixos-etc.RSFsAFiIn2': Directory not empty
Failed to run activate script
reloading user units for teapot...
Error: Failed to restart nixos-activation.service

Caused by:
    Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
restarting sysinit-reactivation.target
```

```
Oct 04 11:58:24 ren kernel: erofs (device erofs): mounted with root inode @ nid 36.
Oct 04 11:58:24 ren kernel: overlayfs: upperdir is in-use as upperdir/workdir of another mount, mount with '-o index=off' to override exclusive upperdir protection.
```
