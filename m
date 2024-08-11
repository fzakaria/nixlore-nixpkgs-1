From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sun, 11 Aug 2024 11:39:35 +0000
Message-ID: <329721.rc1712968043@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712952537@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712952537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1712968043
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +  src = applyPatches {
> +    name = "source";
> +    src = fetchurl {
> +      url = "https://opensource.apple.com/tarballs/xar/xar-${version}.tar.gz";
> +      hash = "sha256-nO5PgLls9ZLMxUWk/dUeTaSlvTtHNJAWN9Z7BD7/PHU=";
> +    };
> +    patches = lib.filesystem.listFilesRecursive ./patches;
> +  };

`fetchFromGitHub` is allowed in the Darwin bootstrap because it’s really a `fetchzip`. It’s only `fetchgit` that’s a problem because it depends on git, which is not in the bootstrap tools.
