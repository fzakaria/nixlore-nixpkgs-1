From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Wed, 13 Mar 2024 14:13:34 +0000
Message-ID: <295557.rc1523337760@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1523321709@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1523321709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1523337760
X-GitHub-Login: ghost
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

perhaps i'm building this wrong. when i build via freshBootstrapTools i don't have to rebuild the world and that is build using the current llvm from the stdenv, so is kind of like if one bumped from llvm11 -> llvm16. perhaps there is something i'm missing.

and thanks for looking at the change!
