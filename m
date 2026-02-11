From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mimalloc: portability improvements
Date: Wed, 11 Feb 2026 08:16:40 +0000
Message-ID: <415633.rc2791956675@nixpkgs.nixlore.dev>
In-Reply-To: <415633.rc2787035318@nixpkgs.nixlore.dev>
References: <415633@nixpkgs.nixlore.dev> <415633.rc2787035318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415633#discussion_r2791956675
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
> @@ -39,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
>      MI_SECURE = secureBuild;
>      MI_BUILD_SHARED = stdenv.hostPlatform.hasSharedLibraries;
>      MI_LIBC_MUSL = stdenv.hostPlatform.libc == "musl";
> +    MI_LOCAL_DYNAMIC_TLS = localDynamicTLS;

Since we apparently have no clear use-case / justification for it, I'd say let's remove this part.
