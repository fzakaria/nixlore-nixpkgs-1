From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Wed, 13 Mar 2024 17:44:39 +0000
Message-ID: <295557.rc1523681279@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1523321709@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1523321709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1523681279
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -1,21 +1,5 @@
> [...]
> -#
> -# The original intent was that bootstrap-tools specified LLVM 11
> -# exhaustively but it didn't. That should be rectified with this
> -# PR. As to why stick with 11? That's just to keep the
> -# bootstrap-tools unchanged.
> -#
> -# https://github.com/NixOS/nixpkgs/pull/267058/files#r1390889848
> -, overlays ? [(self: super: { llvmPackages = super.llvmPackages_11; })]

> `freshBootstrapTools` is supposed to be an easy way to build the bootstrap-tools as currently used

No, this could never be the case, since bootstrap files also contain `pcre2`, `zlib`, `bzip2`, etc., which could be bumped more often than Clang. Even for GCC on Linux,

- The `x86_64-linux` bootstrap files had GCC 9, before the update last month (#288866).
- The `powerpc64le-linux` bootstrap files on master have GCC 10, while `freshBootstrapTools` gives GCC 13.
- The `aarch64-linux` ones have GCC 12 (and are built by me!), and `freshBootstrapTools` also gives GCC 13.

Instead, I consider `freshBootstrapTools` as an easy way to **refresh** the bootstrap tools.
