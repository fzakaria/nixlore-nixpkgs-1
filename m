From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Mon, 12 Aug 2024 10:15:26 +0000
Message-ID: <329721.rc1713485438@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712952537@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712952537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1713485438
X-GitHub-Login: emilazy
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

Right. Then I think it’d be nice to use `fetchFromGitHub` here.
