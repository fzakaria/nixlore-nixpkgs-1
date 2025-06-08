From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gluesql: 0.14.0 -> 0.16.3
Date: Sun, 08 Jun 2025 09:11:06 +0000
Message-ID: <414957.patch.d09d94e5334c@nixpkgs.nixlore.dev>
In-Reply-To: <414957@nixpkgs.nixlore.dev>
References: <414957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414957/commits/d09d94e5334c02bffe884e14ed0b6b706f0db28e
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gluesql/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/gluesql/package.nix b/pkgs/by-name/gl/gluesql/package.nix
index c6bd7d8cb2bf..6cad50c9ae1e 100644
--- a/pkgs/by-name/gl/gluesql/package.nix
+++ b/pkgs/by-name/gl/gluesql/package.nix
@@ -1,13 +1,14 @@
 {
   lib,
   fetchFromGitHub,
+  python3,
   rustPlatform,
   nix-update-script,
 }:
 
 let
   pname = "gluesql";
-  version = "0.14.0";
+  version = "0.16.3";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -16,11 +17,15 @@ rustPlatform.buildRustPackage {
     owner = "gluesql";
     repo = "gluesql";
     rev = "v${version}";
-    hash = "sha256-z2fpyPJfyPtO13Ly7XRmMW3rp6G3jNLsMMFz83Wmr0E=";
+    hash = "sha256-3A/Lru03cO14aKIFS+fu6O8LxF1+tYK+7w97v1PbgyU=";
   };
 
+  nativeBuildInputs = [
+    python3
+  ];
+
   useFetchCargoVendor = true;
-  cargoHash = "sha256-QITNkSB/IneKj0w12FCKV1Y0vRAlOfENs8BpFbDpK2M=";
+  cargoHash = "sha256-MVp3QMF9qXy0P72bOXsRbiV5+k497JjKLNRTjB75kww=";
 
   passthru.updateScript = nix-update-script { };
 
