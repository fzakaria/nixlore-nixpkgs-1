From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdl: unstable-2024-06-10 -> 0-unstable-2025-03-19
Date: Tue, 01 Apr 2025 16:15:22 +0000
Message-ID: <395220.patch.6cfef31b932d@nixpkgs.nixlore.dev>
In-Reply-To: <395220@nixpkgs.nixlore.dev>
References: <395220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395220/commits/6cfef31b932d7f6a6d6fe73d8811b0b570d6dbbc
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdl/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix
index 7edc70d122c7..991385f72052 100644
--- a/pkgs/by-name/qd/qdl/package.nix
+++ b/pkgs/by-name/qd/qdl/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "qdl";
-  version = "unstable-2024-06-10";
+  version = "0-unstable-2025-03-19";
 
   src = fetchFromGitHub {
     owner = "linux-msm";
     repo = "qdl";
-    rev = "cbd46184d33af597664e08aff2b9181ae2f87aa6";
-    sha256 = "sha256-0PeOunYXY0nEEfGFGdguf5+GNN950GhPfMaD8h1ez/8=";
+    rev = "30ac3a8abcfb0825157185f11e595d0c7562c0df";
+    hash = "sha256-5ZV39whIm8qJIBLNdAsR2e8+f0jYjwE9dGNgh6ARPUY=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -33,15 +33,15 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/linux-msm/qdl";
     description = "Tool for flashing images to Qualcomm devices";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
       muscaln
       anas
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     mainProgram = "qdl";
   };
 
