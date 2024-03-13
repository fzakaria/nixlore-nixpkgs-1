From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Wed, 13 Mar 2024 17:10:43 +0000
Message-ID: <295557.rc1523638219@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1523321709@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1523321709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1523638219
X-GitHub-Login: toonn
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

Of course just building the bootstrap-tools doesn't rebuild the world.

`freshBootstrapTools` is supposed to be an easy way to build the bootstrap-tools as currently used, that's why the attribute was added. If Nixpkgs bumps llvmPackages and you build freshBootstrapTools, you're not actually getting the correct bootstrap-tools, you're now getting something that might become the next bootstrap-tools at some point but it's not really relevant. Note that this is orthogonal to intentionally making changes to the bootstrap-tools to develop the next version, like bumping the LLVM pin, that still works.

The only way to keep freshBootstrapTools in sync with the actual bootstrap-tools without pinning is to bump the bootstrap-tools, uploading to tarballs.nixos.org etc., manually every time something affects freshBootstrapTools. That is what would cause a world rebuild every time.

The bootstrap-tools really don't need to be bumped often at all. The LLVM in Darwin stdenv is not coupled to the one in the bootstrap-tools. As long as stdenv builds with the bootstrap-tools there's no need to bump it and cause rebuilding the world.
