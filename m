From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: Fix FreeBSD build
Date: Mon, 22 Apr 2024 15:10:54 +0000
Message-ID: <305408.c2069824398@nixpkgs.nixlore.dev>
In-Reply-To: <305408@nixpkgs.nixlore.dev>
References: <305408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305408#issuecomment-2069824398
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ghostofannalee Even if libc++ 12 puts it in `$out`, Nix will move it to `$dev` in the fixup stage. So I think we can just fix this by moving it to `$dev` earlier.

that worked for llvm12 and llvm16

```diff
diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
index 0e91f50551c5..c630213797db 100644
--- a/pkgs/development/compilers/llvm/common/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/common/libcxx/default.nix
@@ -124,6 +125,7 @@ stdenv.mkDerivation (rec {
   # libc++.so.1 and libc++abi.so or the external cxxabi. ld-wrapper doesn't
   # support linker scripts so the external cxxabi needs to be symlinked in
   postInstall = lib.optionalString (cxxabi != null) ''
+    [[ -d $out/include ]] && { mkdir -p $dev; mv $out/include $dev; }
     lndir ${lib.getDev cxxabi}/include $dev/include/c++/v1
     lndir ${lib.getLib cxxabi}/lib $out/lib
   '';
```

[edit] added diff in PR https://github.com/NixOS/nixpkgs/pull/306027
