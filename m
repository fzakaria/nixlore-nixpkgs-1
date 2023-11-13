From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freshBootstrapTools: Overlay the package set with the desired LLVM
Date: Mon, 13 Nov 2023 10:06:13 +0000
Message-ID: <267058.rc1390889848@nixpkgs.nixlore.dev>
In-Reply-To: <267058.rc1390620173@nixpkgs.nixlore.dev>
References: <267058@nixpkgs.nixlore.dev> <267058.rc1390620173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267058#discussion_r1390889848
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -1,5 +1,8 @@
>  { pkgspath ? ../../.., test-pkgspath ? pkgspath
>  , localSystem ? { system = builtins.currentSystem; }
> +# Specify the desired LLVM version in an overlay to avoid the use of
> +# mismatching versions.

The `llvmPackages` that we take things (clang, libc++ and such) from is specified explicitly to be `llvmPackages_11` to keep the bootstrap-tools stable.

However, tools like otool, install_name_tool and strip are taken straight from `stdenv.cc`, which, after the bump, is a different LLVM version altogether.

This is what caused the mismatch and the simplest solution seems to me to simply get everything using the same LLVM version. The original intent was that bootstrap-tools specified LLVM 11 exhaustively but it didn't. That should be rectified with this PR. As to why stick with 11? That's just to keep the bootstrap-tools unchanged. There's no benefit to changing the bootstrap-tools unless we upload the tarball and use it as the bootstrap for the Darwin stdenv and that causes the most massive of rebuilds. Having the bootstrap-tools tarball differ from what `make-bootstrap-tools.nix` generates is confusing. So until we have a good reason to change the bootstrap-tools, I'd rather keep it as is.
