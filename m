From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_11.libcxx: symlink cxxabi libs into libcxx
Date: Thu, 14 Mar 2024 01:46:40 +0000
Message-ID: <295767.patch.9bed94021922@nixpkgs.nixlore.dev>
In-Reply-To: <295767@nixpkgs.nixlore.dev>
References: <295767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295767/commits/9bed94021922ce31fcf9a3bc257be0eb5481a25b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

present a unified libcxx / libcxxabi lib directory similar to LLVM12+
toolchains. This is required to for building darwin stdenvBootstrapTools which pins
LLVM11 causing it to bootstrap a llvm11 stdenv but the bootstrapping
code expects a unified libcxx / libcxxabi. Thus, builds which explicitly
link to -lc++abi break as the libcxxabi is not in the linker search
path. Symlinking libc++abi into libcxx/lib fixes this.
---
 pkgs/development/compilers/llvm/11/libcxx/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/llvm/11/libcxx/default.nix b/pkgs/development/compilers/llvm/11/libcxx/default.nix
index 10b8c00dd16a..e5a914323373 100644
--- a/pkgs/development/compilers/llvm/11/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/11/libcxx/default.nix
@@ -85,6 +85,13 @@ stdenv.mkDerivation {
     done
   '';
 
+  # workaround needed for building darwin stdenvBootstrapTools which pins
+  # LLVM11 but doesn't provide libcxx.cxxabi in extraPackages to cc-wrapper and
+  # thus libcxx.cxxabi is not added to the link time library search paths.
+  postInstall = ''
+    ln -s ${lib.getLib cxxabi}/lib/lib${cxxabi.libName}* $out/lib/
+  '';
+
   passthru = {
     isLLVM = true;
     inherit cxxabi;
