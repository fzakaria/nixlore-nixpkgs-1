From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Wed, 13 Mar 2024 19:03:24 +0000
Message-ID: <295557.rc1523781217@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1523321709@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1523321709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1523781217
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

Certainly. It is easy to reproduce the bootstrap files for `x86_64-linux`, by
```bash
$ nix build github:NixOS/nixpkgs/<revision>#freshBootstrapTools.bootstrapFiles.{bootstrapTools,busybox} --system x86_64-linux
```
with the revision specified in the metadata:

https://github.com/NixOS/nixpkgs/blob/ccab9e21200bf766affe161ece719441c35e82a3/pkgs/stdenv/linux/bootstrap-files/x86_64-unknown-linux-gnu.nix#L1-L10

We can note down the same thing for the next Darwin bootstrap files update, too.
