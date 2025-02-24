From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] razergenie: remove with lib and use finalAttrs
Date: Mon, 24 Feb 2025 23:23:12 +0000
Message-ID: <384900.patch.f1619a64863a@nixpkgs.nixlore.dev>
In-Reply-To: <384900@nixpkgs.nixlore.dev>
References: <384900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384900/commits/f1619a64863a565092aa077ade21b6eaf65fab36
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/razergenie/default.nix | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/razergenie/default.nix b/pkgs/applications/misc/razergenie/default.nix
index ca5ac7f4a42e..2502acff9d95 100644
--- a/pkgs/applications/misc/razergenie/default.nix
+++ b/pkgs/applications/misc/razergenie/default.nix
@@ -12,18 +12,14 @@
   includeMatrixDiscovery ? false,
 }:
 
-let
-  version = "0.9.0";
+stdenv.mkDerivation (finalAttrs: {
   pname = "razergenie";
-
-in
-stdenv.mkDerivation {
-  inherit pname version;
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "z3ntu";
     repo = "RazerGenie";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "17xlv26q8sdbav00wdm043449pg2424l3yaf8fvkc9rrlqkv13a4";
   };
 
@@ -44,15 +40,15 @@ stdenv.mkDerivation {
     "-Dinclude_matrix_discovery=${lib.boolToString includeMatrixDiscovery}"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/z3ntu/RazerGenie";
     description = "Qt application for configuring your Razer devices under GNU/Linux";
     mainProgram = "razergenie";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
       f4814n
       Mogria
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
-}
+})
