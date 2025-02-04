From: "danielgafni" <danielgafni16@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] address feedback
Date: Tue, 04 Feb 2025 10:37:23 +0000
Message-ID: <379312.patch.6341220b8b1c@nixpkgs.nixlore.dev>
In-Reply-To: <379312@nixpkgs.nixlore.dev>
References: <379312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379312/commits/6341220b8b1ce17a749dfc9ee2b59287e0102132
X-GitHub-Login: danielgafni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nebius-cli/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ne/nebius-cli/package.nix b/pkgs/by-name/ne/nebius-cli/package.nix
index dee1f84481bc..bc418bbed9dc 100644
--- a/pkgs/by-name/ne/nebius-cli/package.nix
+++ b/pkgs/by-name/ne/nebius-cli/package.nix
@@ -42,17 +42,17 @@ in stdenv.mkDerivation {
     '';
 
   doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/nebius version
-  '';
+  nativeCheckInputs = [ lib.versionCheckHook ];
+  versionCheckProgramArg = [ "version" ];
+  versionCheckProgram = "${placeholder "out"}/bin/nebius";
 
-  meta = with lib; {
+  meta = {
     description = "Command-line interface for the Nebius AI Cloud Platform";
     homepage = "https://docs.nebius.com/cli";
-    platforms = platforms.unix;
+    platforms = lib.latforms.unix;
     # Mark as a downloaded binary
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
     maintainers = [{
       email = "danielgafni16@gmail.com";
       name = "Daniel Gafni";
