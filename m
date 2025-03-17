From: "Corbin Wunderlich" <corbin.wunderlich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] [24.11] xpra 6.1.3 -> xpra 6.2.5
Date: Mon, 17 Mar 2025 13:28:17 +0000
Message-ID: <390668.patch.caced2fcd6e6@nixpkgs.nixlore.dev>
In-Reply-To: <390668@nixpkgs.nixlore.dev>
References: <390668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390668/commits/caced2fcd6e60d04347b723b0a4504ca68614214
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backported from 6325e32
---
 pkgs/tools/X11/xpra/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index d5820048b0f0..4e483188f8fa 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -24,6 +24,7 @@
   lz4,
   nv-codec-headers-10,
   nvidia_x11 ? null,
+  cudaPackages,
   pam,
   pandoc,
   pango,
@@ -40,7 +41,7 @@
   xorgserver,
   xxHash,
   clang,
-}:
+}@args:
 
 let
   inherit (python3.pkgs) cython buildPythonApplication;
@@ -76,13 +77,15 @@ let
 in
 buildPythonApplication rec {
   pname = "xpra";
-  version = "6.1.3";
+  version = "6.2.5";
+
+  stdenv = if withNvenc then cudaPackages.backendStdenv else args.stdenv;
 
   src = fetchFromGitHub {
     owner = "Xpra-org";
     repo = "xpra";
     rev = "v${version}";
-    hash = "sha256-b21kSHaveRzJhFvdNaFdoQpC9B3Hu0X79EOIjkbvxWk=";
+    hash = "sha256-XY8NZhWCRLjpgq0dOClzftvMR7g/X64b+OYyjOGC/lM=";
   };
 
   patches = [
