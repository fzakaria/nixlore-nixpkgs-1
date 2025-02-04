From: "Spy" <spy@cosmics.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] fix maintainer issue
Date: Tue, 04 Feb 2025 03:27:23 +0000
Message-ID: <379249.patch.9c6287cc606e@nixpkgs.nixlore.dev>
In-Reply-To: <379249@nixpkgs.nixlore.dev>
References: <379249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379249/commits/9c6287cc606e0621f20ec25df524b701a3832d71
X-GitHub-Login: supercoolspy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/choreo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ch/choreo/package.nix b/pkgs/by-name/ch/choreo/package.nix
index 9a55974e41ea..079ff78ce224 100644
--- a/pkgs/by-name/ch/choreo/package.nix
+++ b/pkgs/by-name/ch/choreo/package.nix
@@ -35,18 +35,18 @@ rustPlatform.buildRustPackage rec {
     owner = "SleipnirGroup";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-0000000000000000000000000000000000000000000000000000";
+    hash = lib.fakeSha256;
   };
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = cargoRoot;
 
   sourceRoot = src.name;
-  cargoHash = "sha256-w2Rw3oakZ46NaYG/mkjpO1t6MqSeF1is24sB4RbDAOc=";
+  cargoHash = lib.fakeSha256;
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit pname version src;
-    hash = "sha256-E1dfaEezU1EOGEqH+bURxgDx7mEUseKGQcVnhvoED7k=";
+    hash = lib.fakeSha256;
   };
 
   nativeBuildInputs =
@@ -88,7 +88,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://choreo.autos/";
     description = "A graphical tool for planning time-optimized trajectories for autonomous mobile robots in the FIRST Robotics Competition.";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ supercoolspy ];
+    # maintainers = with lib.maintainers; [ supercoolspy ];
     mainProgram = "choreo";
   };
 }
