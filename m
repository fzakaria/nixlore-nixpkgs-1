From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add objectstore test, refactor testing structure
Date: Tue, 11 Jun 2024 12:18:22 +0000
Message-ID: <319048.rc1634760970@nixpkgs.nixlore.dev>
In-Reply-To: <319048.patch.0b31ada92bde@nixpkgs.nixlore.dev>
References: <319048@nixpkgs.nixlore.dev> <319048.patch.0b31ada92bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319048#discussion_r1634760970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-objectstore.nix b/nixos/tests/nextcloud/with-objectstore.nix
> @@ -0,0 +1,94 @@
> [...]
> +  testScript = let
> +    withRcloneEnv = pkgs.writeScript "with-rclone-env" ''
> +      #!${pkgs.runtimeShell}
> +      export RCLONE_CONFIG_NEXTCLOUD_TYPE=webdav
> +      export RCLONE_CONFIG_NEXTCLOUD_URL="http://nextcloud/remote.php/dav/files/${adminuser}"
> +      export RCLONE_CONFIG_NEXTCLOUD_VENDOR="nextcloud"
> +      export RCLONE_CONFIG_NEXTCLOUD_USER="${adminuser}"
> +      export RCLONE_CONFIG_NEXTCLOUD_PASS="$(${pkgs.rclone}/bin/rclone obscure ${adminpass})"

```suggestion
      export RCLONE_CONFIG_NEXTCLOUD_PASS="$(${lib.getExe pkgs.rclone} obscure ${adminpass})"
```

Since there is currently a treewide PR doing that, we might as well
