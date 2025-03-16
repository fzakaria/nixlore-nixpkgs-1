From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] intel-gmmlib: 22.6.0 -> 22.7.1
Date: Sun, 16 Mar 2025 12:37:30 +0000
Message-ID: <390376.patch.52d2aeabcc32@nixpkgs.nixlore.dev>
In-Reply-To: <390376@nixpkgs.nixlore.dev>
References: <390376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390376/commits/52d2aeabcc3266e6615f90cb700fdeb577cc2d97
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-gmmlib/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/in/intel-gmmlib/package.nix b/pkgs/by-name/in/intel-gmmlib/package.nix
index d0db954fe51d..6416136a9e15 100644
--- a/pkgs/by-name/in/intel-gmmlib/package.nix
+++ b/pkgs/by-name/in/intel-gmmlib/package.nix
@@ -6,23 +6,27 @@
   # for passthru.tests
   intel-compute-runtime,
   intel-media-driver,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
   pname = "intel-gmmlib";
-  version = "22.6.0";
+  version = "22.7.1";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "gmmlib";
     rev = "intel-gmmlib-${version}";
-    hash = "sha256-3A5bTrRIm7ZOz2Si8u2GSDr5vIOr9NOaMRu0PbqZAIs=";
+    hash = "sha256-Wm9bHe65ak7ERSEgrSO9x9hUV6ypRbODoY4eodebOVE=";
   };
 
   nativeBuildInputs = [ cmake ];
 
-  passthru.tests = {
-    inherit intel-compute-runtime intel-media-driver;
+  passthru = {
+    tests = {
+      inherit intel-compute-runtime intel-media-driver;
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
@@ -38,6 +42,9 @@ stdenv.mkDerivation rec {
       "x86_64-linux"
       "i686-linux"
     ];
-    maintainers = with maintainers; [ SuperSandro2000 ];
+    maintainers = with maintainers; [
+      SuperSandro2000
+      ners
+    ];
   };
 }
