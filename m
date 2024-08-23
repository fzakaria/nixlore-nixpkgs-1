From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Fri, 23 Aug 2024 13:06:16 +0000
Message-ID: <329721.rc1728940305@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712952537@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712952537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1728940305
X-GitHub-Login: tie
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

Updated to use `fetchFromGitHub`.
