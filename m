From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Wed, 21 May 2025 20:10:46 +0000
Message-ID: <390150.rc2101078862@nixpkgs.nixlore.dev>
In-Reply-To: <390150.rc2101043390@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev> <390150.rc2101043390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#discussion_r2101078862
X-GitHub-Login: dwt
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

Yeah, also the fetchpatch was not actually added in this pull request, but merely a whitespace change. I kind of hope that once the automated change to fetchpatch2 is through, there will once again be only a fetchpatch and no two of them, as that is uneccessarily confusing.
