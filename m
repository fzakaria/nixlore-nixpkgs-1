From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sun, 04 Feb 2024 02:38:44 +0000
Message-ID: <270727.c1925557409@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1925557409
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with 
```
# time.timeZone = "";
system.etc.overlay.enable = true;
systemd.sysusers.enable = true;
```
During activation
```
remounting /etc...
mount: /tmp/tmp.aNpgBX4W8F: special device overlay does not exist.
       dmesg(1) may have more information after failed mount system call.
Moving mount
Mounting beneath top mount
Invalid argument | move-mount.c: 546: main: mount_setattr
Attaching mount /tmp/tmp.aNpgBX4W8F -> /etc
Moving single attached mount
umount: /etc: not mounted.
```

dmesg
```
overlayfs: failed to resolve '/.rw-etc/upper': -2
```
