From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mimalloc: portability improvements
Date: Mon, 09 Feb 2026 08:31:09 +0000
Message-ID: <415633.rc2781283612@nixpkgs.nixlore.dev>
In-Reply-To: <415633.patch.d8c6c327f43c@nixpkgs.nixlore.dev>
References: <415633@nixpkgs.nixlore.dev> <415633.patch.d8c6c327f43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415633#discussion_r2781283612
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
> @@ -37,10 +37,19 @@ stdenv.mkDerivation (finalAttrs: {
>    cmakeFlags = lib.mapAttrsToList lib.cmakeBool {
>      MI_INSTALL_TOPLEVEL = true;
>      MI_SECURE = secureBuild;
> -    MI_BUILD_SHARED = !stdenv.hostPlatform.isStatic;
> +    MI_BUILD_SHARED = !stdenv.hostPlatform.isStatic && stdenv.hostPlatform.hasSharedLibraries;

Do we even need the `isStatic` condition?

Just `MI_BUILD_SHARED = stdenv.hostPlatform.hasSharedLibraries` seems like the right thing conceptually.
