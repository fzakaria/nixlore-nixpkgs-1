From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: 0.12.0 -> 0.12.1
Date: Sat, 15 Jun 2024 22:15:10 +0000
Message-ID: <317896.r2121037448@nixpkgs.nixlore.dev>
In-Reply-To: <317896@nixpkgs.nixlore.dev>
References: <317896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317896#pullrequestreview-2121037448
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built zig with clang on linux and then ran nixpkgs-review
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2bfb7251126f..c5c3f29c59a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25029,6 +25029,7 @@ with pkgs;
   # requires a newer Apple SDK
   zig_0_12 = darwin.apple_sdk_11_0.callPackage ../development/compilers/zig/0.12 {
     llvmPackages = llvmPackages_17;
+    stdenv = clangStdenv;
   };
   zig = zig_0_12;
 
```
Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built:

- cargo-lambda
- cargo-zigbuild
- clipbuzz
- glsl_analyzer
- mepo
- ncdu
- river
- river.man
- rivercarro
- waylock
- zig_0_12
- zig_0_12.doc
- zls

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
