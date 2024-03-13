From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Wed, 13 Mar 2024 18:16:21 +0000
Message-ID: <295557.rc1523718633@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1523321709@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1523321709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1523718633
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

You're right, @wegank. I guess I'm trying to justify how it used to be historically.

This does highlight to me that it's currently highly inconvenient to try to reproduce the bootstrap-tools. Surely we want that to be more transparent?
