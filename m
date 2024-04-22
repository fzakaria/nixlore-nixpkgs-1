From: "annalee" <167609412+ghostofannalee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.libcxx: Fix FreeBSD build
Date: Mon, 22 Apr 2024 15:19:05 +0000
Message-ID: <306027.patch.81931f54c2cc@nixpkgs.nixlore.dev>
In-Reply-To: <306027@nixpkgs.nixlore.dev>
References: <306027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306027/commits/81931f54c2ccd1736e019905125bf516f2b64da7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

older LLVMs (12) don't install headers into $dev, so move headers if
$out/include exists before the lndir step
---
 pkgs/development/compilers/llvm/common/libcxx/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
index 0e91f50551c5..7ee523f35bf1 100644
--- a/pkgs/development/compilers/llvm/common/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/common/libcxx/default.nix
@@ -123,7 +123,12 @@ stdenv.mkDerivation (rec {
   # libc++.so is a linker script which expands to multiple libraries,
   # libc++.so.1 and libc++abi.so or the external cxxabi. ld-wrapper doesn't
   # support linker scripts so the external cxxabi needs to be symlinked in
+  #
+  # Older versions (at least 12) install the headers in $out. They will be
+  # moved to $dev eventually either way, but we move them now so the lndir
+  # invocation succeeds.
   postInstall = lib.optionalString (cxxabi != null) ''
+    moveToOutput include "$dev"
     lndir ${lib.getDev cxxabi}/include $dev/include/c++/v1
     lndir ${lib.getLib cxxabi}/lib $out/lib
   '';
