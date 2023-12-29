From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.12.3 -> 2.12.3-unstable-2023-12-14
Date: Fri, 29 Dec 2023 16:03:07 +0000
Message-ID: <277555.rc1438317553@nixpkgs.nixlore.dev>
In-Reply-To: <277555.rc1438313880@nixpkgs.nixlore.dev>
References: <277555@nixpkgs.nixlore.dev> <277555.rc1438313880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277555#discussion_r1438317553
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

Looking at the patches, we do not care about the `--without-output` but https://gitlab.gnome.org/GNOME/libxml2/-/commit/d7714f977d1670c475d45600fb07668b2505605e might be fixing some stuff (though there does not appear to be any issue referenced).
