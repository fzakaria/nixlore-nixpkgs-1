From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] embree2: set updateScript
Date: Mon, 21 Apr 2025 17:29:48 +0000
Message-ID: <400578.patch.22b2e84417e6@nixpkgs.nixlore.dev>
In-Reply-To: <400578@nixpkgs.nixlore.dev>
References: <400578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400578/commits/22b2e84417e621dc237283ffd9a49e9fa6051e1a
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/embree/2.x.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/embree/2.x.nix b/pkgs/development/libraries/embree/2.x.nix
index c3a0adf867e9..e199f67f7859 100644
--- a/pkgs/development/libraries/embree/2.x.nix
+++ b/pkgs/development/libraries/embree/2.x.nix
@@ -12,16 +12,17 @@
   libpng,
   libpthreadstubs,
   libX11,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "embree";
   version = "2.17.4";
 
   src = fetchFromGitHub {
     owner = "embree";
     repo = "embree";
-    rev = "v2.17.4";
+    tag = "v${finalAttrs.version}";
     sha256 = "0q3r724r58j4b6cbyy657fsb78z7a2c7d5mwdp7552skynsn2mn9";
   };
 
@@ -41,6 +42,16 @@ stdenv.mkDerivation {
     libX11
     libpthreadstubs
   ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "v(2.*)"
+      ];
+    };
+  };
+
   meta = with lib; {
     description = "High performance ray tracing kernels from Intel";
     homepage = "https://embree.github.io/";
@@ -48,4 +59,4 @@ stdenv.mkDerivation {
     license = licenses.asl20;
     platforms = [ "x86_64-linux" ];
   };
-}
+})
