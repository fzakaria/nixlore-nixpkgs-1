From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools, thrift: Fix setuptools to give thrift python 3.12 support
Date: Thu, 18 Jul 2024 15:43:08 +0000
Message-ID: <328182.rc1683075019@nixpkgs.nixlore.dev>
In-Reply-To: <328182.patch.14de765006c0@nixpkgs.nixlore.dev>
References: <328182@nixpkgs.nixlore.dev> <328182.patch.14de765006c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328182#discussion_r1683075019
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
> @@ -22,6 +23,13 @@ buildPythonPackage rec {
>    patches = [
>      ./tag-date.patch
>      ./setuptools-distutils-C++.patch
> +    (fetchpatch {
> +      # PR: https://github.com/pypa/setuptools/pull/4484
> +      # Fix error, ModuleNotFoundError: No module named 'distutils', for function byte_compile
> +      name = "fix-byte-complie.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/pypa/setuptools/pull/4484.patch";

It is not clear whether upstream will accept the patch as is, because there's a clear separation between what's in `setuptools/_distutils` (which does not depend on `setuptools`, and whose patches should be sent to https://github.com/pypa/distutils) and the rest. I'd suggest putting the patch in the Nixpkgs tree.
