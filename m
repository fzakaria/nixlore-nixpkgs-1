From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Wed, 21 May 2025 20:01:10 +0000
Message-ID: <390150.rc2101064841@nixpkgs.nixlore.dev>
In-Reply-To: <390150.rc2101043390@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev> <390150.rc2101043390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#discussion_r2101064841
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

[That's still so new, it's not yet documented](https://nixos.org/manual/nixpkgs/unstable/#fetchpatch). The only difference seems to be, that it uses a newer version of patchutils, to combat sha-breakage by GitHub. The Code does not make it clear when this might happen, but none the less that seems like a good idea.
