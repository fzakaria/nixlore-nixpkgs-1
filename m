From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typescript: 5.8.2 -> 5.8.3
Date: Thu, 05 Jun 2025 19:51:20 +0000
Message-ID: <411350.rc2130096061@nixpkgs.nixlore.dev>
In-Reply-To: <411350.rc2129288326@nixpkgs.nixlore.dev>
References: <411350@nixpkgs.nixlore.dev> <411350.rc2129288326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411350#discussion_r2130096061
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

> I sent the reverting PR in #414309

I don't think we should revert this unless future versions of typescript are going to work with upstream's lock file.
