From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: add ensureUsers.*.passwordFile option
Date: Fri, 12 Jul 2024 15:17:56 +0000
Message-ID: <326306.rc1676090633@nixpkgs.nixlore.dev>
In-Reply-To: <326306.rc1675992985@nixpkgs.nixlore.dev>
References: <326306@nixpkgs.nixlore.dev> <326306.rc1675992985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326306#discussion_r1676090633
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -189,6 +189,19 @@ in
>                '';
>              };
>  
> +            passwordFile = mkOption {
> +              type = with lib.types; nullOr path;

Indeed. Would `apply = toString` remedy this?
