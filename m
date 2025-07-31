From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Thu, 31 Jul 2025 05:04:44 +0000
Message-ID: <320432.rc2244358781@nixpkgs.nixlore.dev>
In-Reply-To: <320432.rc2244235010@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev> <320432.rc2244235010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#discussion_r2244358781
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -248,7 +256,16 @@ in stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [ openssl ]
>      ++ optionals stdenv.isDarwin [ libiconv Security ]
> -    ++ optional (!withBundledLLVM) llvmShared;
> +    ++ optional (!withBundledLLVM) llvmShared.lib
> +    ++ optional (useLLVM && !withBundledLLVM) [

> It doesn't matter that much since it gets flattened

I don't think so. I applied the patch below, and the build failure was resolved.
```patch
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -391,15 +391,9 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ]
   ++ optional (!withBundledLLVM) llvmShared.lib
-  ++ optional (useLLVM && !withBundledLLVM && !stdenv.targetPlatform.isFreeBSD) [
-    llvmPackages.libunwind
-    # Hack which is used upstream https://github.com/gentoo/gentoo/blob/master/dev-lang/rust/rust-1.78.0.ebuild#L284
-    (runCommandLocal "libunwind-libgcc" { } ''
-      mkdir -p $out/lib
-      ln -s ${llvmPackages.libunwind}/lib/libunwind.so $out/lib/libgcc_s.so
-      ln -s ${llvmPackages.libunwind}/lib/libunwind.so $out/lib/libgcc_s.so.1
-    '')
-  ];
+  ++ optional (
+    useLLVM && !withBundledLLVM && !stdenv.targetPlatform.isFreeBSD
+  ) llvmPackages.libunwind;
 
   outputs = [
     "out"
```
