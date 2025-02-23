From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeRustPlatform: hygenic splicing
Date: Sun, 23 Feb 2025 11:26:39 +0000
Message-ID: <384493.rc1966749205@nixpkgs.nixlore.dev>
In-Reply-To: <384493.patch.c489a3a09a9d@nixpkgs.nixlore.dev>
References: <384493@nixpkgs.nixlore.dev> <384493.patch.c489a3a09a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384493#discussion_r1966749205
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
> @@ -1,39 +1,46 @@
> [...]
> +let
>    f =
>      self:
>      let
>        inherit (self) callPackage;
> +      callPackages = callPackage ({ callPackages }: callPackages) { };
> +      stdenv = callPackage ({ stdenv }: stdenv) { };
> +      targetStdenv = callPackage ({ pkgsTargetTarget }: pkgsTargetTarget.stdenv) { };

If there's a better way of fetching packages from the parent scope, I would love to know.
