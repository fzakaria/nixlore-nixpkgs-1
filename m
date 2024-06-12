From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add objectstore test, refactor testing structure
Date: Wed, 12 Jun 2024 08:18:47 +0000
Message-ID: <319048.rc1636028236@nixpkgs.nixlore.dev>
In-Reply-To: <319048.rc1634767795@nixpkgs.nixlore.dev>
References: <319048@nixpkgs.nixlore.dev> <319048.rc1634767795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319048#discussion_r1636028236
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-objectstore.nix b/nixos/tests/nextcloud/with-objectstore.nix
> @@ -64,31 +65,39 @@ in {
> [...]
> -      grep -r "hello world" /tmp
> +      set -euxo pipefail
> +      diff <(echo 'hello world') <(${pkgs.rclone}/bin/rclone cat nextcloud:test-shared-file)
>      '';
>    in ''
>      start_all()
>      nextcloud.wait_for_unit("multi-user.target")
>      nextcloud.wait_for_unit("minio.service")

There's no `nextcloud.service`. Also, fpm being up does not imply a successful response (e.g. DB connectivity issues, configuration issues etc.).
