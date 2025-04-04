From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vmware-workstation: modernize
Date: Fri, 04 Apr 2025 10:05:59 +0000
Message-ID: <395985.patch.09ff535e100a@nixpkgs.nixlore.dev>
In-Reply-To: <395985@nixpkgs.nixlore.dev>
References: <395985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395985/commits/09ff535e100a3681936602f98ab71d4b4783d3f4
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/vm/vmware-workstation/package.nix | 21 +++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 79414bbd0381..3d3652bb1ec2 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -35,19 +35,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vmware-workstation";
-  # base - versions
   version = "17.6.3";
   build = "24583834";
 
-  # macOS - versions
-  unlockerVersion = "3.0.5";
-
-  # macOS - Unlocker
-  unlockerSrc = fetchFromGitHub {
+  macOSUnlockerSrc = fetchFromGitHub {
     owner = "paolo-projects";
     repo = "unlocker";
-    rev = "${finalAttrs.unlockerVersion}";
-    sha256 = "sha256-JSEW1gqQuLGRkathlwZU/TnG6dL/xWKW4//SfE+kO0A=";
+    tag = "3.0.5";
+    hash = "sha256-JSEW1gqQuLGRkathlwZU/TnG6dL/xWKW4//SfE+kO0A=";
   };
 
   vmware-unpack-env = buildFHSEnv {
@@ -121,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postPatch = lib.optionalString enableMacOSGuests ''
-    cp -R "${finalAttrs.unlockerSrc}" unlocker/
+    cp -R "${finalAttrs.macOSUnlockerSrc}" unlocker/
 
     substituteInPlace unlocker/unlocker.py --replace \
       "/usr/lib/vmware/bin/" "$out/lib/vmware/bin"
@@ -375,13 +370,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Industry standard desktop hypervisor for x86-64 architecture";
     homepage = "https://www.vmware.com/products/workstation-pro.html";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       cawilliamson
       deinferno
       vifino
