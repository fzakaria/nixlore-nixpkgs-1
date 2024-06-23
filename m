From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: ensure newline in --files-from
Date: Sun, 23 Jun 2024 17:15:53 +0000
Message-ID: <319807.rc1650133845@nixpkgs.nixlore.dev>
In-Reply-To: <319807.patch.e4a4da8794d0@nixpkgs.nixlore.dev>
References: <319807@nixpkgs.nixlore.dev> <319807.patch.e4a4da8794d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319807#discussion_r1650133845
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
> @@ -137,6 +141,7 @@ import ./make-test-python.nix (
>            # test that remote-from-file-backup produces a snapshot
>            "systemctl start restic-backups-remote-from-file-backup.service",
>            'restic-remote-from-file-backup snapshots --json | ${pkgs.jq}/bin/jq "length | . == 1"',
> +          'restic-remote-from-file-backup snapshots --json | ${pkgs.jq}/bin/jq -r ".[0].paths[]" | grep "/opt/a_dir/a_file_2"',

Why not replicate the `diff` invocation as seen in line 139?
