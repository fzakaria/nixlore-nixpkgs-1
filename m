From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniaudio: export miniaudio header
Date: Tue, 27 May 2025 08:50:45 +0000
Message-ID: <411069.rc2108619630@nixpkgs.nixlore.dev>
In-Reply-To: <411069.rc2108586310@nixpkgs.nixlore.dev>
References: <411069@nixpkgs.nixlore.dev> <411069.rc2108586310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411069#discussion_r2108619630
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miniaudio/package.nix b/pkgs/by-name/mi/miniaudio/package.nix
> @@ -15,8 +15,9 @@ stdenv.mkDerivation rec {
>    };
>  
>    installPhase = ''
> -    mkdir -p $out
> +    mkdir -p $out/include
>      cp -r $src/* $out/
> +    mv $out/miniaudio.h $out/include/

Well, make sure to check that all existing users still build either way.
