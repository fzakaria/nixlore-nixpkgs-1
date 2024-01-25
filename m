From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: unbreak on x86_64-darwin
Date: Thu, 25 Jan 2024 13:08:42 +0000
Message-ID: <282727.rc1466356761@nixpkgs.nixlore.dev>
In-Reply-To: <282727.patch.c086ed061324@nixpkgs.nixlore.dev>
References: <282727@nixpkgs.nixlore.dev> <282727.patch.c086ed061324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282727#discussion_r1466356761
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/libcxx/default.nix b/pkgs/development/compilers/llvm/17/libcxx/default.nix
> @@ -54,6 +54,14 @@ stdenv.mkDerivation rec {
>        hash = "sha256-LNoPg1KCoP8RWxU/AzHR52f4Dww24I9BGQJedMhFxyQ=";
>        relative = "libcxx";
>      })
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
> +    # https://github.com/llvm/llvm-project/issues/64226
> +    (fetchpatch {
> +      name = "0042-mbstate_t-not-defined.patch";
> +      url = "https://github.com/macports/macports-ports/raw/acd8acb171f1658596ed1cf25da48d5b932e2d19/lang/llvm-17/files/0042-mbstate_t-not-defined.patch";

macports is only patching older systems. https://github.com/macports/macports-ports/commit/acd8acb171f1658596ed1cf25da48d5b932e2d19  can we modify the patch to only add the extra include for when the build is know to fail? so when a newer framework is used it doesn't get the extra include?

the patch applies to llvmPackages_git too. been using both to test stuff -- thanks!
