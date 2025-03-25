From: "r14c" <hello@r14c.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fix it more
Date: Tue, 25 Mar 2025 19:09:00 +0000
Message-ID: <393168.patch.8d5e7c354a86@nixpkgs.nixlore.dev>
In-Reply-To: <393168@nixpkgs.nixlore.dev>
References: <393168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393168/commits/8d5e7c354a866628d91a43c79d368f9e11d437b1
X-GitHub-Login: r14c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/chicken/5/overrides.nix         | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index acdfa3c768cf..d70592be7107 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -71,6 +71,12 @@ in
   epoxy =
     old:
     (addToPropagatedBuildInputsWithPkgConfig pkgs.libepoxy old)
+    // {
+      env.NIX_CFLAGS_COMPILE = toString [
+        "-Wno-incompatible-pointer-types"
+        "-Wno-int-conversion"
+      ];
+    }
     // lib.optionalAttrs stdenv.cc.isClang {
       env.NIX_CFLAGS_COMPILE = toString [
         "-Wno-error=incompatible-function-pointer-types"
@@ -98,6 +104,20 @@ in
   freetype = addToBuildInputsWithPkgConfig pkgs.freetype;
   fuse = addToBuildInputsWithPkgConfig pkgs.fuse;
   gl-utils = addPkgConfig;
+  gl-math =
+    old:
+    {
+      env.NIX_CFLAGS_COMPILE = toString [
+        "-Wno-incompatible-pointer-types"
+        "-Wno-int-conversion"
+      ];
+    }
+    // lib.optionalAttrs stdenv.cc.isClang {
+      env.NIX_CFLAGS_COMPILE = toString [
+        "-Wno-error=incompatible-function-pointer-types"
+        "-Wno-error=int-conversion"
+      ];
+    };
   glfw3 = addToBuildInputsWithPkgConfig pkgs.glfw3;
   glls = addPkgConfig;
   iconv = addToBuildInputs (lib.optional stdenv.hostPlatform.isDarwin pkgs.libiconv);
