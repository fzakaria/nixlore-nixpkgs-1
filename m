From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sofia-sip: fix build with gcc-14
Date: Sat, 28 Dec 2024 22:56:25 +0000
Message-ID: <368610.rc1899030368@nixpkgs.nixlore.dev>
In-Reply-To: <368610.rc1898897873@nixpkgs.nixlore.dev>
References: <368610@nixpkgs.nixlore.dev> <368610.rc1898897873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368610#discussion_r1899030368
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sofia-sip/default.nix b/pkgs/development/libraries/sofia-sip/default.nix
> @@ -20,6 +21,14 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # Fix build with gcc 14 from https://github.com/freeswitch/sofia-sip/pull/249
> +    (fetchpatch {
> +      url = "https://github.com/freeswitch/sofia-sip/pull/249/commits/46b02f0655af0a9594e805f09a8ee99278f84777.patch";
> +      hash = "sha256-duvkBocn2otG84kC3E7V1ikl4uj4G+iB/dnAELzGFbI=";
> +    })

Oops, yeah, ou're of course right.
