From: "stove" <stove@rivosinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: add backward compat dir for libstdcxxClang
Date: Mon, 11 Nov 2024 20:58:28 +0000
Message-ID: <355276.patch.4fbb8f653576@nixpkgs.nixlore.dev>
In-Reply-To: <355276@nixpkgs.nixlore.dev>
References: <355276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355276/commits/4fbb8f6535763959be6014abd9a72a4d477707ff
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clang with libstdc++ needs to also have the backward compat include
directory to support deprecated headers. This is normally added
by the clang driver[1], but not when using -nostdinc as clang does
in nixpkgs.

[1]: https://github.com/llvm/llvm-project/blob/ca9f5b6c3edc0ae76322ae3e30f304a6c0d64546/clang/lib/Driver/ToolChains/Gnu.cpp#L3362
---
 pkgs/build-support/cc-wrapper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index eadcd5bf0bcc..e9e7ced822cd 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -595,6 +595,7 @@ stdenvNoCC.mkDerivation {
     + optionalString (libcxx == null && isClang && (useGccForLibs && gccForLibs.langCC or false)) ''
       for dir in ${gccForLibs}/include/c++/*; do
         echo "-isystem $dir" >> $out/nix-support/libcxx-cxxflags
+        echo "-isystem $dir/backward" >> $out/nix-support/libcxx-cxxflags
       done
       for dir in ${gccForLibs}/include/c++/*/${targetPlatform.config}; do
         echo "-isystem $dir" >> $out/nix-support/libcxx-cxxflags
