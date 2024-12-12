From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/30] libcxx: Mark broken tests
Date: Thu, 12 Dec 2024 01:59:35 +0000
Message-ID: <364423.patch.6bdb182e2650@nixpkgs.nixlore.dev>
In-Reply-To: <364423@nixpkgs.nixlore.dev>
References: <364423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364423/commits/6bdb182e2650107b675ed22aecfec7d8e52e6422
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/llvm/stage-2/libcxx.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/llvm/stage-2/libcxx.nix b/pkgs/development/rocm-modules/6/llvm/stage-2/libcxx.nix
index 97a804f817cd..c61031b2e93f 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-2/libcxx.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-2/libcxx.nix
@@ -35,6 +35,14 @@ callPackage ../base.nix rec {
     "-DLIBCXXABI_INSTALL_HEADERS=OFF"
   ];
 
+  expectedFailLitTests = [
+    "libcxx/selftest/modules/std-and-std.compat-module.sh.cpp"
+    "libcxx/selftest/modules/std-module.sh.cpp"
+    "libcxx/selftest/modules/std.compat-module.sh.cpp"
+    "std/modules/std.compat.pass.cpp"
+    "std/modules/std.pass.cpp"
+  ];
+
   # Most of these can't find `bash` or `mkdir`, might just be hard-coded paths, or PATH is altered
   extraPostPatch = ''
     chmod +w -R ../libcxx/test/{libcxx,std}
