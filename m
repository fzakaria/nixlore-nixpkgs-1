From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mupdf: 1.23.6 -> 1.24.0
Date: Mon, 25 Mar 2024 23:50:52 +0000
Message-ID: <298783.rc1538375363@nixpkgs.nixlore.dev>
In-Reply-To: <298783.rc1538332487@nixpkgs.nixlore.dev>
References: <298783@nixpkgs.nixlore.dev> <298783.rc1538332487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298783#discussion_r1538375363
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -83,15 +84,16 @@ stdenv.mkDerivation rec {
> [...]
> +        --replace-fail 'struct (unnamed' '(unnamed struct'
>      done
>    '';
>  
>    makeFlags = [
>      "prefix=$(out)"
>      "shared=yes"
> +    "USE_SONAME=no"

Do you have an idea why https://github.com/ArtifexSoftware/mupdf/blob/1.24.0/Makefile#L644 doesn't have an effect? The non-version shared library is supposed to be created even without setting `USE_SONAME=no`.
