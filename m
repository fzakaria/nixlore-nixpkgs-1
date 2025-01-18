From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.traits: fix build
Date: Sat, 18 Jan 2025 16:10:27 +0000
Message-ID: <373698.rc1921098601@nixpkgs.nixlore.dev>
In-Reply-To: <373698.patch.9f99c0e05ef3@nixpkgs.nixlore.dev>
References: <373698@nixpkgs.nixlore.dev> <373698.patch.9f99c0e05ef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373698#discussion_r1921098601
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/traits/default.nix b/pkgs/development/python-modules/traits/default.nix
> @@ -17,15 +20,19 @@ buildPythonPackage rec {
>      hash = "sha256-qbv9ngwIt94H6G72TmnLlqKcIQWkO/gyzYsWL6HiL0Q=";
>    };
>  
> -  # Circular dependency
> -  doCheck = false;
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/enthought/traits/pull/1767/commits/58d4ea897a35e3f285944ed5c3ee6632c32acc94.patch";

Fetch https://github.com/enthought/traits/commit/a20f2154b2c79eb8550ea9228d1a4415ff51b72a and use includes/excludes instead.
