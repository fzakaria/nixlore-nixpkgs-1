From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add objectstore test, refactor testing structure
Date: Tue, 11 Jun 2024 12:26:48 +0000
Message-ID: <319048.rc1634773465@nixpkgs.nixlore.dev>
In-Reply-To: <319048.patch.0b31ada92bde@nixpkgs.nixlore.dev>
References: <319048@nixpkgs.nixlore.dev> <319048.patch.0b31ada92bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319048#discussion_r1634773465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
> @@ -5,25 +5,110 @@
> [...]
> +      export RCLONE_CONFIG_NEXTCLOUD_PASS="$(rclone obscure ${config.adminpass})"
> +      exec "$@"
> +    ''}";
> +    test-helpers.upload-sample = "${pkgs.writeShellScript "rclone-upload" ''
> +      <<<'hi' rclone rcat nextcloud:test-shared-file
> +    ''}";
> +    test-helpers.check-sample = "${pkgs.writeShellScript "check-sample" ''
> +      #!${pkgs.runtimeShell}

```suggestion
```
