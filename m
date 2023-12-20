From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 20 Dec 2023 02:16:17 +0000
Message-ID: <272865.rc1432175528@nixpkgs.nixlore.dev>
In-Reply-To: <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
References: <272865@nixpkgs.nixlore.dev> <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272865#discussion_r1432175528
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -9,6 +9,21 @@ with lib;
>  let
>    libDir = "/var/lib/bacula";

```suggestion
  inherit (lib)
    concatStringsSep
    literalExpression
    mdDoc
    mkOption
    optional
    optionalString
    types
    # and any other used functions from lib
    ;
```

+ remove the `with lib;`

https://nix.dev/guides/best-practices#with-scopes
