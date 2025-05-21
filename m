From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Wed, 21 May 2025 20:07:29 +0000
Message-ID: <390150.rc2101074393@nixpkgs.nixlore.dev>
In-Reply-To: <390150.rc2101043390@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev> <390150.rc2101043390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#discussion_r2101074393
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
> @@ -54,25 +55,54 @@ stdenv.mkDerivation rec {
> [...]
> +      (lib.cmakeBool "ENABLE_TESTS" true)
> +      (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--exclude-regex;'${excludeTestsRegex}'")
> +    ];
> +
> +  patches =
> +    [
> +      # Remove on next release
> +      (fetchpatch {

My comment was mostly to propagate the new stuff, it's not a required change, and on top of that, this change can be automated easily.
