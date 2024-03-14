From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_11.libcxx: symlink cxxabi libs into libcxx
Date: Thu, 14 Mar 2024 03:27:31 +0000
Message-ID: <295767.c1996322110@nixpkgs.nixlore.dev>
In-Reply-To: <295767@nixpkgs.nixlore.dev>
References: <295767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295767#issuecomment-1996322110
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eh. regardless of adding a symlink or using propagatedBuildInputs the stdenvBuildTools build fails with:

going to spend my effort to just unpin LLVM11 rather than mess around with whatever the issue is here.

```console
error: output '/nix/store/aqn02d28riawi0h7819k6z2shyafkycs-stdenv-darwin' is not allowed to refer to the following paths:
         /nix/store/axrhbnny1x7207hny0887j3rzz7snjid-libcxxabi-11.1.0
error: 1 dependencies of derivation '/nix/store/lirfy39xrraniq5ddvsp9wh65px6c3z3-apple-framework-CoreFoundation-11.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/25vwq5x4ya4j19h3gfsr3d3sd73b3q34-autoreconf-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ffqd3bwbv9fy35igxflfnz7bp2n3djba-libSystem-11.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pqg80pwkkb969gi6f10fjcv5znlsyd81-nuke-references.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yw6inckaz7mfprc7ypdv58zz52f17qb9-pkg-config-wrapper-0.29.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/axghn2d03vjqjgav1sa0vkvn2fcgp3xa-ps-adv_cmds-119.drv' failed to build
error: 1 dependencies of derivation '/nix/store/syy92g6f19l7iggdlvv1hqlsmw5xs1nc-stdenv-bootstrap-tools.drv' failed to build
error: build of '/nix/store/96gnq4vsslfijfd3l24s5v3q828ng3kz-stdenv-bootstrap-tools.drv', '/nix/store/syy92g6f19l7iggdlvv1hqlsmw5xs1nc-stdenv-bootstrap-tools.drv', '/nix/store/vbyji520aw5hbyp2w78g4rvycxqg9mds-test.drv' failed```
