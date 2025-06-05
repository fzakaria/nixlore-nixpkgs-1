From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typescript: 5.8.2 -> 5.8.3
Date: Thu, 05 Jun 2025 17:35:48 +0000
Message-ID: <411350.rc2129515313@nixpkgs.nixlore.dev>
In-Reply-To: <411350.rc2129288326@nixpkgs.nixlore.dev>
References: <411350@nixpkgs.nixlore.dev> <411350.rc2129288326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411350#discussion_r2129515313
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
> @@ -1,40 +1,72 @@
> [...]
> +    hash = "sha256-cuddvrksLm65o0y1nXT6tcLubzKgMkqJQF9hZdWgg3Q=";
>    };
>  
> -  patches = [
> -    ./disable-dprint-dstBundler.patch
> -  ];
> +  postPatch = ''
> +    ln -s '${./package-lock.json}' package-lock.json

Not matching meaning they don't even work together? It's okay if some details don't match.
