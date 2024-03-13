From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Wed, 13 Mar 2024 14:35:45 +0000
Message-ID: <295557.rc1523377147@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1523321709@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1523321709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1523377147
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

i just tried:
`nix-build  pkgs/top-level/release.nix -A stdenvBootstrapTools.x86_64-apple-darwin`
after running freshbuildtools and that performed no rebuilds. so i think i am building this correctly.

it also seems that the bootstrap-tools used in the actual bootstrap haven't been updated in a long time. 2020, 2021. i just don't see what the benefit of pinning the compiler. at the very least it makes it harder to test if someone is making compiler changes thinking that just building freshBootstrapTools will test the pinned version, not realizing that the overrides is passing in an empty `[]` and thus not building with the pinned compiler. commit the change and then realize that the tools are all broken on staging-next :-(
