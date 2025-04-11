From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: fix test timeouts
Date: Fri, 11 Apr 2025 13:25:13 +0000
Message-ID: <397734.rc2039562550@nixpkgs.nixlore.dev>
In-Reply-To: <397734.rc2038375253@nixpkgs.nixlore.dev>
References: <397734@nixpkgs.nixlore.dev> <397734.rc2038375253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397734#discussion_r2039562550
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/re2/package.nix b/pkgs/by-name/re/re2/package.nix
> @@ -44,7 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
>    propagatedBuildInputs = [ abseil-cpp ] ++ lib.optionals (!stdenv.hostPlatform.isStatic) [ icu ];
>  
>    cmakeFlags =
> -    [ (lib.cmakeBool "RE2_BUILD_TESTING" true) ]
> +    [
> +      (lib.cmakeBool "RE2_BUILD_TESTING" true)
> +      (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--timeout;999999")

I would think it makes more sense to handle timeout logic in the nix builder than in the test suite, so from my perspective 999999 is a good solution
