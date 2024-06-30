From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Sun, 30 Jun 2024 11:39:50 +0000
Message-ID: <307123.rc1660161454@nixpkgs.nixlore.dev>
In-Reply-To: <307123.patch.d6cf181343c0@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev> <307123.patch.d6cf181343c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#discussion_r1660161454
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
> @@ -1,64 +1,96 @@
> [...]
> +          <https://github.com/go-shiori/shiori/blob/master/docs/Configuration.md#overall-configuration>
> +        '';
> +      };
> +
> +      databaseUrl = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;
> +        example = "postgresql:///shiori?host=/run/postgresql";

│[eve] Jun 30 11:39:14 eve shiori[1233953]: time="2024-06-30T11:39:14Z" level=fatal msg="error opening database" error="unsupported database scheme: postgresql"
