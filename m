From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mimalloc: portability improvements
Date: Tue, 10 Feb 2026 21:07:47 +0000
Message-ID: <415633.rc2790295892@nixpkgs.nixlore.dev>
In-Reply-To: <415633.rc2787035318@nixpkgs.nixlore.dev>
References: <415633@nixpkgs.nixlore.dev> <415633.rc2787035318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415633#discussion_r2790295892
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
> @@ -39,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
>      MI_SECURE = secureBuild;
>      MI_BUILD_SHARED = stdenv.hostPlatform.hasSharedLibraries;
>      MI_LIBC_MUSL = stdenv.hostPlatform.libc == "musl";
> +    MI_LOCAL_DYNAMIC_TLS = localDynamicTLS;

No idea, this was taken from #380289, which on the matter of this flag states
> Allow enabling `MI_LOCAL_DYNAMIC_TLS`, which is useful in some cases for shared libraries
