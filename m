From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Mon, 13 Nov 2023 16:07:26 +0000
Message-ID: <266270.rc1391327736@nixpkgs.nixlore.dev>
In-Reply-To: <266270.rc1391209508@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev> <266270.rc1391209508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#discussion_r1391327736
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -187,6 +192,16 @@ in
>                '';
>              };
>  
> +            ensureDBOwnership = mkOption {
> +              type = types.bool;
> +              default = false;

to be fair, it would explode, for users that don't have a corresponding DB.
