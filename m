From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add data dir config for meilisearch
Date: Fri, 28 Feb 2025 22:53:19 +0000
Message-ID: <369216.rc1976094094@nixpkgs.nixlore.dev>
In-Reply-To: <369216.patch.d07257638e51@nixpkgs.nixlore.dev>
References: <369216@nixpkgs.nixlore.dev> <369216.patch.d07257638e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369216#discussion_r1976094094
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
> @@ -61,6 +61,15 @@ in
> [...]
>      };
>  
> +    dataDir = lib.mkOption {
> +      description = ''
> +        Location where meilisearch should persist its data. If not set, systemd's "dynamic user
> +        defaults" will be used, which means /var/lib/meilisearch
> +      '';
> +      default = null;

I think we can default to /var/lib/meilisearch and skip the null checks everywhere.
The readwrite directive will essentially not have effect and same for the tmp rules.
