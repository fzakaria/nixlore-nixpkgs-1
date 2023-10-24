From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Tue, 24 Oct 2023 06:21:53 +0000
Message-ID: <262107.rc1369674947@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#discussion_r1369674947
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/2.x.nix b/pkgs/development/compilers/sbcl/2.x.nix
> @@ -41,29 +41,13 @@ stdenv.mkDerivation rec {
> [...]
> -  ''
> -  + (if purgeNixReferences
> +  postPatch = (lib.optionalString (builtins.elem stdenv.hostPlatform.system [
> +    "x86_64-linux"
> +    "x86_64-darwin"
> +    "aarch64-linux"
> +  ]) ''
> +    rm tests/foreign-stack-alignment.impure.lisp

This test fails on x86_64-darwin, but only when run from within a `nix develop ...#sbcl`. Not if I just build sbcl directly on the host. So there's something nixpkgs-specific going on.. My OS is clang 14; I've tried from nixpkgs with clang 11 (default) and 16 and neither worked ( I guess I could try with 14 but I assume at this point that won't make a difference). I'm not sure what else is different.. maybe which zlib is being linked for core compression?

To complicate matters further: this test works fine on aarch64-darwin. The plot thickens!
