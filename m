From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.12.3 -> 2.12.3-unstable-2023-12-14
Date: Fri, 29 Dec 2023 15:54:43 +0000
Message-ID: <277555.rc1438313880@nixpkgs.nixlore.dev>
In-Reply-To: <277555.patch.66e33c14d960@nixpkgs.nixlore.dev>
References: <277555@nixpkgs.nixlore.dev> <277555.patch.66e33c14d960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277555#discussion_r1438313880
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -46,6 +46,11 @@ libxml = stdenv.mkDerivation rec {
>      hash = "sha256-jI8QkjQKif8yvEStXJaTr/m8ino+FhuyOWZuXRWsmqo=";
>    };
>  
> +  patches = [
> +    # Backport that fixes perlPackages.XMLLibXML
> +    ./io-Fix-memory-lifetime-issue-with-input-buffers.patch

We might want to fetch it from the 2.12 branch `https://gitlab.gnome.org/GNOME/libxml2/-/commit/1b6362ea443192a5334b9e682e4725dcd1e2071e.patch`

Or event just point to [2.12 branch HEAD](https://gitlab.gnome.org/GNOME/libxml2/-/commits/2.12/?ref_type=heads) since 2.12.4 is [planned](https://github.com/shlomif/perl-XML-LibXML/issues/81#issuecomment-1854165670) but not here yet.
