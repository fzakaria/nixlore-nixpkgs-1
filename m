From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Mon, 13 Nov 2023 14:43:36 +0000
Message-ID: <266270.rc1391209508@nixpkgs.nixlore.dev>
In-Reply-To: <266270.patch.d57926c0b62f@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev> <266270.patch.d57926c0b62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#discussion_r1391209508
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

Would it make sense to default this to true?
