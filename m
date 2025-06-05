From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typescript: 5.8.2 -> 5.8.3
Date: Thu, 05 Jun 2025 19:05:54 +0000
Message-ID: <411350.rc2129902230@nixpkgs.nixlore.dev>
In-Reply-To: <411350.rc2129288326@nixpkgs.nixlore.dev>
References: <411350@nixpkgs.nixlore.dev> <411350.rc2129288326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411350#discussion_r2129902230
X-GitHub-Login: JohnRTitor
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

> Another idea was to save this lockfile in a forked repository

That's a security risk I am afraid.
