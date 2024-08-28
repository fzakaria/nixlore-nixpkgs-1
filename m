From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.gammu-smsd: remove `with lib;`
Date: Wed, 28 Aug 2024 20:50:50 +0000
Message-ID: <338020.rc1735275830@nixpkgs.nixlore.dev>
In-Reply-To: <338020.patch.460eb13f4ee7@nixpkgs.nixlore.dev>
References: <338020@nixpkgs.nixlore.dev> <338020.patch.460eb13f4ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338020#discussion_r1735275830
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gammu-smsd.nix b/nixos/modules/services/misc/gammu-smsd.nix
> @@ -10,33 +8,33 @@ let
> [...]
> +    ${lib.optionalString (cfg.backend.service == "sql" && cfg.backend.sql.driver == "sqlite") ''
>        Driver = ${cfg.backend.sql.driver}
>        DBDir = ${cfg.backend.sql.database}
>      ''}
>  
> -    ${optionalString (cfg.backend.service == "sql" && cfg.backend.sql.driver == "native_pgsql") (
> +    ${lib.optionalString (cfg.backend.service == "sql" && cfg.backend.sql.driver == "native_pgsql") (
>        with cfg.backend; ''

watch out for this `with`
