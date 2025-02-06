From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: Split python module into separate derivation
Date: Thu, 06 Feb 2025 07:05:02 +0000
Message-ID: <370251.rc1944204919@nixpkgs.nixlore.dev>
In-Reply-To: <370251.rc1938565689@nixpkgs.nixlore.dev>
References: <370251@nixpkgs.nixlore.dev> <370251.rc1938565689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370251#discussion_r1944204919
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
> @@ -103,7 +104,7 @@ buildPythonPackage rec {
>        # import from $out
>        rm -r mapnik
>      ''
> -    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    + lib.optionalString python.stdenv.hostPlatform.isDarwin ''

This was using `python.stdenv` before as well. I only removed the `let` indirection.
It's not clear to me whether you want this changed and if so to what.
