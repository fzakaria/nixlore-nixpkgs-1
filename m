From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxhash: pkgConfigModules, drop flags
Date: Wed, 05 Jun 2024 18:53:47 +0000
Message-ID: <298392.rc1628287927@nixpkgs.nixlore.dev>
In-Reply-To: <298392.patch.5e9ee3e380f7@nixpkgs.nixlore.dev>
References: <298392@nixpkgs.nixlore.dev> <298392.patch.5e9ee3e380f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298392#discussion_r1628287927
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xxHash/default.nix b/pkgs/development/libraries/xxHash/default.nix
> @@ -4,14 +4,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Cyan4973";
>      repo = "xxHash";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";
>      hash = "sha256-kofPs01jb189LUjYHHt+KxDifZQWl0Hm779711mvWtI=";
>    };

I don't think the finalAttrs pattern is helpful here, see the comment in https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138982188.

You could override `version` later - but still get exactly the same thing, because the hash doesn't change. Plus you can't actually change the hash that way.
