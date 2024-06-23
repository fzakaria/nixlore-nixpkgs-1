From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogs: fix problem to connect gogs to postgres
Date: Sun, 23 Jun 2024 16:51:26 +0000
Message-ID: <290628.rc1650127853@nixpkgs.nixlore.dev>
In-Reply-To: <290628.patch.ae056780a63f@nixpkgs.nixlore.dev>
References: <290628@nixpkgs.nixlore.dev> <290628.patch.ae056780a63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290628#discussion_r1650127853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gogs.nix b/nixos/modules/services/misc/gogs.nix
> @@ -5,6 +5,7 @@ with lib;
>  let
>    cfg = config.services.gogs;
>    opt = options.services.gogs;
> +  sslMode = if cfg.database.type == "postgres" then "SSL_MODE = disable" else "";

```suggestion
  sslMode = lib.optionalString (cfg.database.type == "postgres") "SSL_MODE = disable";
```
