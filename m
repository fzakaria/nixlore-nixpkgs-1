From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arduino-cli: remove 'with lib'
Date: Mon, 19 May 2025 12:13:36 +0000
Message-ID: <408698.patch.ec1b8d5ea8e7@nixpkgs.nixlore.dev>
In-Reply-To: <408698@nixpkgs.nixlore.dev>
References: <408698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408698/commits/ec1b8d5ea8e71964aeaec0c3f3c2edec8279e4b5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60faec14b9b10b984706b471b65d822e90fdc458)
---
 pkgs/by-name/ar/arduino-cli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ar/arduino-cli/package.nix b/pkgs/by-name/ar/arduino-cli/package.nix
index faabfedf9552..d1023f24e958 100644
--- a/pkgs/by-name/ar/arduino-cli/package.nix
+++ b/pkgs/by-name/ar/arduino-cli/package.nix
@@ -71,16 +71,16 @@ let
       unset HOME
     '';
 
-    meta = with lib; {
+    meta = {
       inherit (src.meta) homepage;
       description = "Arduino from the command line";
       mainProgram = "arduino-cli";
       changelog = "https://github.com/arduino/arduino-cli/releases/tag/${version}";
-      license = [
-        licenses.gpl3Only
-        licenses.asl20
+      license = with lib.licenses; [
+        gpl3Only
+        asl20
       ];
-      maintainers = with maintainers; [
+      maintainers = with lib.maintainers; [
         ryantm
         sfrijters
       ];
