From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typescript: 5.8.2 -> 5.8.3
Date: Thu, 05 Jun 2025 19:09:21 +0000
Message-ID: <411350.rc2129917924@nixpkgs.nixlore.dev>
In-Reply-To: <411350.rc2129288326@nixpkgs.nixlore.dev>
References: <411350@nixpkgs.nixlore.dev> <411350.rc2129288326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411350#discussion_r2129917924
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

> This is the diff result of GitHub(v5.8.3) and npmjs.

does it build with npmjs lockfile or github repo lockfile? If it builds with github repo lockfile, we can try to fetch it.
