From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bindiff: 8-unstable-2024-11-11, binexport: 12-unstable-2024-11-01
Date: Sun, 15 Dec 2024 20:08:58 +0000
Message-ID: <355232.rc1885836741@nixpkgs.nixlore.dev>
In-Reply-To: <355232.patch.4e485924299f@nixpkgs.nixlore.dev>
References: <355232@nixpkgs.nixlore.dev> <355232.patch.4e485924299f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355232#discussion_r1885836741
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bindiff/package.nix b/pkgs/by-name/bi/bindiff/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +}:
> +let
> +  binexport' = binexport.override { inherit enableIDA; };
> +
> +  sqlite = fetchzip {
> +    url = "https://sqlite.org/2024/sqlite-amalgamation-3450100.zip";
> +    hash = "sha256-bJoMjirsBjm2Qk9KPiy3yV3+8b/POlYe76/FQbciHro=";
> +  };

Is there any way we can make this update-able, i.e. with a separate derivation? Or should it not be, because upstream needs a fixed version? If so, we might want to have a comment here.
