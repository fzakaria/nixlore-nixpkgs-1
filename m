From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add objectstore test, refactor testing structure
Date: Wed, 12 Jun 2024 08:42:07 +0000
Message-ID: <319048.rc1636060790@nixpkgs.nixlore.dev>
In-Reply-To: <319048.rc1634782112@nixpkgs.nixlore.dev>
References: <319048@nixpkgs.nixlore.dev> <319048.rc1634782112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319048#discussion_r1636060790
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-objectstore.nix b/nixos/tests/nextcloud/with-objectstore.nix
> @@ -0,0 +1,96 @@
> [...]
> +      environment.systemPackages = [ pkgs.minio-client ];
> +
> +      services.nextcloud.config.objectstore.s3 = {
> +        enable = true;
> +        bucket = "nextcloud";
> +        autocreate = true;
> +        key = accessKey;
> +        secretFile = "${pkgs.writeText "secretKey" secretKey}";

No:
```
       error: A definition for option `nodes.nextcloud.services.nextcloud.config.objectstore.s3.secretFile' is not of type `string'. Definition values:
       - In `<unknown-file>': <derivation secretKey>
```
