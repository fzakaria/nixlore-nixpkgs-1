From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] your_spotify: fix broken symlinks
Date: Wed, 23 Apr 2025 11:15:38 +0000
Message-ID: <382320.rc2055826246@nixpkgs.nixlore.dev>
In-Reply-To: <382320.rc2055807156@nixpkgs.nixlore.dev>
References: <382320@nixpkgs.nixlore.dev> <382320.rc2055807156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382320#discussion_r2055826246
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/your_spotify/package.nix b/pkgs/by-name/yo/your_spotify/package.nix
> @@ -51,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      mkdir -p $out/share/your_spotify
>      cp -r node_modules $out/share/your_spotify/node_modules
> +    rm node_modules/@your_spotify/{client,dev,server}

Good point. I thought it would fail to built locally but it didn't? Maybe missing some option. Should be fixed now.
