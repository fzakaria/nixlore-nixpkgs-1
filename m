From: "iamanaws" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-bluetooth: unstable-2023-02-03 -> 0-unstable-2025-04-14
Date: Mon, 09 Jun 2025 03:24:30 +0000
Message-ID: <415180.patch.56f7ba5b1413@nixpkgs.nixlore.dev>
In-Reply-To: <415180@nixpkgs.nixlore.dev>
References: <415180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415180/commits/56f7ba5b1413706480da3ddf67e5df19d380e0e2
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-bluetooth/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ro/rofi-bluetooth/package.nix b/pkgs/by-name/ro/rofi-bluetooth/package.nix
index 10c6131b8a57..b07bcf0a0755 100644
--- a/pkgs/by-name/ro/rofi-bluetooth/package.nix
+++ b/pkgs/by-name/ro/rofi-bluetooth/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation {
   pname = "rofi-bluetooth";
-  version = "0-unstable-2023-02-03";
+  version = "0-unstable-2025-04-14";
 
   src = fetchFromGitHub {
     owner = "nickclyde";
     repo = "rofi-bluetooth";
     # https://github.com/nickclyde/rofi-bluetooth/issues/19
-    rev = "9d91c048ff129819f4c6e9e48a17bd54343bbffb";
-    sha256 = "sha256-1Xe3QFThIvJDCUznDP5ZBzwZEMuqmxpDIV+BcVvQDG8=";
+    rev = "0cca4d4aa1c82c9373ce5da781d73683a29484c6";
+    hash = "sha256-ggYoCWRuCi1WKcwb+0zVwq3WvSqJQBitI+/XTpOc6uw=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -37,12 +37,15 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Rofi-based interface to connect to bluetooth devices and display status info";
     homepage = "https://github.com/nickclyde/rofi-bluetooth";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ MoritzBoehme ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      MoritzBoehme
+      iamanaws
+    ];
     mainProgram = "rofi-bluetooth";
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
