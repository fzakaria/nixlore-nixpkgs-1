From: "h4rldev" <h4rldev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniaudio: export miniaudio header
Date: Tue, 27 May 2025 06:07:53 +0000
Message-ID: <411069.rc2108257951@nixpkgs.nixlore.dev>
In-Reply-To: <411069.rc2107601884@nixpkgs.nixlore.dev>
References: <411069@nixpkgs.nixlore.dev> <411069.rc2107601884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411069#discussion_r2108257951
X-GitHub-Login: h4rldev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miniaudio/package.nix b/pkgs/by-name/mi/miniaudio/package.nix
> @@ -16,7 +16,9 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out
> +    mkdir -p $out/include
>      cp -r $src/* $out/
> +    cp -r $src/miniaudio.h $out/include/

It's got a miniaudio.c file, and I'm pretty sure it refers to the header relatively in the same directory.
Though it seems empty only defining a macro to "enable it", so I don't think it's needed
