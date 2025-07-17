From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-orc: Fix cross-compilation
Date: Thu, 17 Jul 2025 16:07:44 +0000
Message-ID: <425014.rc2213756375@nixpkgs.nixlore.dev>
In-Reply-To: <425014.patch.c2639125b97f@nixpkgs.nixlore.dev>
References: <425014@nixpkgs.nixlore.dev> <425014.patch.c2639125b97f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425014#discussion_r2213756375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-orc/package.nix b/pkgs/by-name/ap/apache-orc/package.nix
> @@ -44,12 +44,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      (lib.cmakeBool "BUILD_JAVA" false)
> +      (lib.cmakeBool "STOP_BUILD_ON_WARNING" true)
> +      (lib.cmakeBool "INSTALL_VENDORED_LIBS" false)
> +    ]
> +    ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) [
> +      # Fix (RiscV) cross-compilation
> +      (lib.cmakeFeature "HAS_PRE_1970_EXITCODE" "0")
> +      (lib.cmakeFeature "HAS_POST_2038_EXITCODE" "0")

Maybe we should set those based on this? https://github.com/apache/orc/blob/09693fee2d65a49a6a65b5774cf4eb2001bedf3c/conan/all/conanfile.py#L161-L162

no idea if that would be correct
