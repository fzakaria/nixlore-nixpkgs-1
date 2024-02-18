From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sun, 18 Feb 2024 10:14:57 +0000
Message-ID: <289593.rc1493727371@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1493388801@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1493388801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1493727371
X-GitHub-Login: martinetd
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

I'd have expected it to be pulled in the root if you use it with `${pkgs.findutils}/bin/find`, but if you tried I guess this is good enough (I'm not really that worried ls output would change -- it's more of a "it's not really easy to parse with multiple directories content")
