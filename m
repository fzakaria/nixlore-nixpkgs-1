From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] your_spotify: fix broken symlinks
Date: Wed, 23 Apr 2025 11:03:11 +0000
Message-ID: <382320.rc2055807156@nixpkgs.nixlore.dev>
In-Reply-To: <382320.patch.1d868ace31b8@nixpkgs.nixlore.dev>
References: <382320@nixpkgs.nixlore.dev> <382320.patch.1d868ace31b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382320#discussion_r2055807156
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/your_spotify/package.nix b/pkgs/by-name/yo/your_spotify/package.nix
> @@ -51,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      mkdir -p $out/share/your_spotify
>      cp -r node_modules $out/share/your_spotify/node_modules
> +    rm node_modules/@your_spotify/{client,dev,server}

Will this... actually work? The symlinks are removed only after copying, so they still end up in `$out`?
