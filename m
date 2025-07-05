From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chibi: pass out dir when calling make
Date: Sat, 05 Jul 2025 03:17:46 +0000
Message-ID: <422313.rc2186491792@nixpkgs.nixlore.dev>
In-Reply-To: <422313.rc2186453151@nixpkgs.nixlore.dev>
References: <422313@nixpkgs.nixlore.dev> <422313.rc2186453151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422313#discussion_r2186491792
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chibi/package.nix b/pkgs/by-name/ch/chibi/package.nix
> @@ -18,9 +18,9 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> -  installPhase = ''
> -    make install PREFIX="$out"
> -  '';
> +  makeFlags = [
> +    "PREFIX=$(out)"

Thanks!
