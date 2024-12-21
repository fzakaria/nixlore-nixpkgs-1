From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quast: 5.0.2 -> 5.3.0
Date: Sat, 21 Dec 2024 05:19:51 +0000
Message-ID: <367008.patch.3714bac22fd3@nixpkgs.nixlore.dev>
In-Reply-To: <367008@nixpkgs.nixlore.dev>
References: <367008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367008/commits/3714bac22fd3a7f4ccaf28045bdfd6b233acc1c9
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quast/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/qu/quast/package.nix b/pkgs/by-name/qu/quast/package.nix
index 97ec9186e265..773753d8fd22 100644
--- a/pkgs/by-name/qu/quast/package.nix
+++ b/pkgs/by-name/qu/quast/package.nix
@@ -14,17 +14,18 @@ in
 
 pythonPackages.buildPythonApplication rec {
   pname = "quast";
-  version = "5.0.2";
+  version = "5.3.0";
 
   src = fetchurl {
     url = "https://github.com/ablab/quast/releases/download/${pname}_${version}/${pname}-${version}.tar.gz";
-    sha256 = "13ml8qywbb4cc7wf2x7z5mz1rjqg51ab8wkizwcg4f6c40zgif6d";
+    hash = "sha256-rJ26A++dClHXqeLFaCYQTnjzQPYmOjrTk2SEQt68dOw=";
   };
 
   pythonPath = with pythonPackages; [
     simplejson
     joblib
     setuptools
+    distutils
     matplotlib
   ];
 
@@ -58,15 +59,15 @@ pythonPackages.buildPythonApplication rec {
   # Tests need to download data files, so manual run after packaging is needed
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Evaluates genome assemblies by computing various metrics";
     homepage = "https://github.com/ablab/quast";
-    sourceProvenance = with sourceTypes; [
+    sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryNativeCode # source bundles binary dependencies
     ];
-    license = licenses.gpl2;
-    maintainers = [ maintainers.bzizou ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.bzizou ];
+    platforms = lib.platforms.all;
   };
 }
