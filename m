From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.matplotlib: 3.8.4 -> 3.9.0; add a testing derivation to passthru.tests
Date: Fri, 14 Jun 2024 07:55:04 +0000
Message-ID: <319357.rc1639424362@nixpkgs.nixlore.dev>
In-Reply-To: <319357.rc1638780550@nixpkgs.nixlore.dev>
References: <319357@nixpkgs.nixlore.dev> <319357.rc1638780550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319357#discussion_r1639424362
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -172,28 +176,49 @@ buildPythonPackage rec {
> [...]
> -      system_qhull = true;
> -      # LTO not working in darwin stdenv, see #19312
> -      enable_lto = !stdenv.isDarwin;
> -    };
> +    # In previous version v3.8.4 we used this passthru.config to generate an
> +    # INI build configuration file. Now upstream switched to meson, so we
> +    # retain sort of compatibility with the attribute set we had in the past,
> +    # and we generate the `mesonFlags` from this attribute set.

> We don't really need to preserve those, especially if the names are not the same and it takes a 4 line comment to explain it.

Hmm yes I guess you are right.. hopefully no body relied upon that config outside of Nixpkgs.
