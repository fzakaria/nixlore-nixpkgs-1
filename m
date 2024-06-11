From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add objectstore test, refactor testing structure
Date: Tue, 11 Jun 2024 12:29:24 +0000
Message-ID: <319048.rc1634782112@nixpkgs.nixlore.dev>
In-Reply-To: <319048.patch.0b31ada92bde@nixpkgs.nixlore.dev>
References: <319048@nixpkgs.nixlore.dev> <319048.patch.0b31ada92bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319048#discussion_r1634782112
X-GitHub-Login: SuperSandro2000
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

```suggestion
        secretFile = pkgs.writeText "secretKey" secretKey;
```
