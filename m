From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: add ensureUsers.*.passwordFile option
Date: Fri, 12 Jul 2024 14:14:13 +0000
Message-ID: <326306.rc1675992985@nixpkgs.nixlore.dev>
In-Reply-To: <326306.patch.c56832f8a7ab@nixpkgs.nixlore.dev>
References: <326306@nixpkgs.nixlore.dev> <326306.patch.c56832f8a7ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326306#discussion_r1675992985
X-GitHub-Login: Ma27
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

I still think that `types.path` for secrets is a huge footgun. As soon as somebody does `${foo}` rather than `toString foo` in a subsequent change somewhere, the file will be written into the store without a warning.
