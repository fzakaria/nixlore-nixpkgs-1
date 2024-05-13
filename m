From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny: fix build on x86_64-darwin
Date: Mon, 13 May 2024 07:58:11 +0000
Message-ID: <311138.rc1598035887@nixpkgs.nixlore.dev>
In-Reply-To: <311138.rc1598031662@nixpkgs.nixlore.dev>
References: <311138@nixpkgs.nixlore.dev> <311138.rc1598031662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311138#discussion_r1598035887
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny/default.nix b/pkgs/applications/networking/instant-messengers/cinny/default.nix
> @@ -29,6 +29,9 @@ buildNpmPackage rec {
>  
>    npmDepsHash = "sha256-4R+To2LhcnEM9x1noo6MhCckyBKgPWiAi7zgDqAmaN0=";
>  
> +  # Fix error: no member named 'aligned_alloc' in the global namespace
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.isDarwin && stdenv.isx86_64) "-D_LIBCPP_HAS_NO_LIBRARY_ALIGNED_ALLOCATION=1";

forgot to mention. that if you do choose `-D_LIBCPP_HAS_NO_LIBRARY_ALIGNED_ALLOCATION=1` the condition should be something like `stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "11"` or something. though, that doesn't seem completely correct either.
