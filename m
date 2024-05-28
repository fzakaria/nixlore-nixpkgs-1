From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix linking against libc++ with lld
Date: Tue, 28 May 2024 08:31:21 +0000
Message-ID: <315251.rc1616819389@nixpkgs.nixlore.dev>
In-Reply-To: <315251.patch.6d9f4caa6505@nixpkgs.nixlore.dev>
References: <315251@nixpkgs.nixlore.dev> <315251.patch.6d9f4caa6505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315251#discussion_r1616819389
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -47,10 +47,15 @@ stdenv.mkDerivation rec {
>      ++ lib.optional (stdenv.isDarwin && stdenv.isx86_64) "--with-lg-vaddr=48"
>    ;
>  
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-Wno-error=array-bounds";
> +  env = {
> +    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-Wno-error=array-bounds";
> +    # Tries to reference undefined shlibs
> +    NIX_LDFLAGS = lib.optionalString (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17") "--allow-shlib-undefined";

is this necessary? `pkgsLLVM.jemalloc` builds fine for me without this change and the changes to checkFlags below.
