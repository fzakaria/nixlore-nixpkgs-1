From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sat, 17 Feb 2024 20:14:46 +0000
Message-ID: <289593.rc1493397982@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1493388801@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1493388801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1493397982
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
> @@ -48,16 +48,22 @@ import ./make-test-python.nix {
> [...]
> -              paths = machine.succeed('chroot-exec ls -1 / | paste -sd,').strip()
> -              assert_eq(paths, "bin,nix,run")
> +              paths = machine.succeed('chroot-exec ls -Am /').strip()
> +              assert_eq(paths, "bin, dev, etc, nix, proc, root, run, sys, usr, var")
> +              # systemd’s setup_namespace() calls base_filesystem_create()
> +              # which creates those usual top level directories.
> +              # Check that they're empty.
> +              paths = machine.succeed('chroot-exec ls -Am /dev /etc /proc /root /sys /usr /var | paste -sd,').strip()

I tried `find` but it was not available in the chroot and it was not immediately obvious to me how to put it in there, so I sticked with `ls`. Isn't `ls` output stable/sorted enough here?
