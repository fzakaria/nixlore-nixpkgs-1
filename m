From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mir: 2.17.0 -> 2.17.2
Date: Wed, 11 Sep 2024 13:50:04 +0000
Message-ID: <341197.patch.641065ae1947@nixpkgs.nixlore.dev>
In-Reply-To: <341197@nixpkgs.nixlore.dev>
References: <341197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341197/commits/641065ae1947a7e719e3a434c03b9bf02a88a293
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mir/common.nix  | 8 ++++----
 pkgs/servers/mir/default.nix | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index fa147541fc4b..37a428361018 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -196,16 +196,16 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = ./update.sh;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Display server and Wayland compositor developed by Canonical";
     homepage = "https://mir-server.io";
     changelog = "https://github.com/canonical/mir/releases/tag/v${finalAttrs.version}";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
       onny
       OPNA2608
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     pkgConfigModules = [
       "miral"
       "mircommon"
diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
index b61419eacf47..eee124bde90f 100644
--- a/pkgs/servers/mir/default.nix
+++ b/pkgs/servers/mir/default.nix
@@ -5,8 +5,8 @@ let
 in
 {
   mir = common {
-    version = "2.17.0";
-    hash = "sha256-iDJ7NIFoSSXjMrHK2I6Linf7z0hvShj8fr6BGxgK5gE=";
+    version = "2.17.2";
+    hash = "sha256-OwOGt3X7+UchksyPf/sodit2PHpSlpP2S3gkCPcdzfE=";
   };
 
   mir_2_15 = common {
