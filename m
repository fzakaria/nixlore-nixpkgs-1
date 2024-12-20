From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot remount /etc while rebuilding with `etc.overlay` enabled
Date: Fri, 20 Dec 2024 10:40:44 +0000
Message-ID: <303262.c2556737011@nixpkgs.nixlore.dev>
In-Reply-To: <303262@nixpkgs.nixlore.dev>
References: <303262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303262#issuecomment-2556737011
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also reproduced this

```
stopping the following units: systemd-resolved.service
activating the configuration...
remounting /etc...
mount: /tmp/nixos-etc.fie93LzdVP: overlay already mounted on /etc.
       dmesg(1) may have more information after failed mount system call.
Moving mount
Mounting beneath top mount
Attaching mount /tmp/nixos-etc.fie93LzdVP -> /etc
Moving single attached mount
Invalid argument | move-mount.c: 553: main: move_mount
Activation script snippet 'etc' failed (1)
Failed to run activate script
reloading user units for merrkry...
Error: Failed to restart nixos-activation.service

Caused by:
    Unit nixos-activation.service not found.
restarting sysinit-reactivation.target
Failed to restart sysinit-reactivation.target: Unit sysinit-reactivation.target not found.
starting the following units: systemd-resolved.service
```

This happens regardless of `enableNg` enabled or not.

Unfortunately I lack the knowledge about what happens behind the scripts. Please tell me if any debug information is required.
