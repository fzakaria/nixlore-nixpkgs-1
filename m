From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] librenms: switch to buildComposerProject2
Date: Sat, 08 Feb 2025 12:05:03 +0000
Message-ID: <380332.patch.d12c4194c22a@nixpkgs.nixlore.dev>
In-Reply-To: <380332@nixpkgs.nixlore.dev>
References: <380332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380332/commits/d12c4194c22a78bc9d2edcf84bad6c625de9997e
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librenms/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/librenms/package.nix b/pkgs/by-name/li/librenms/package.nix
index 2e24cc56a5c3..d6821216c3b1 100644
--- a/pkgs/by-name/li/librenms/package.nix
+++ b/pkgs/by-name/li/librenms/package.nix
@@ -25,7 +25,7 @@
 let
   phpPackage = php82.withExtensions ({ enabled, all }: enabled ++ [ all.memcached ]);
 in
-phpPackage.buildComposerProject rec {
+phpPackage.buildComposerProject2 rec {
   pname = "librenms";
   version = "25.1.0";
 
@@ -36,7 +36,7 @@ phpPackage.buildComposerProject rec {
     sha256 = "sha256-Uo+JOgb1KSZkludoupIIGnuK88ER3LthGnGmShpkrNU=";
   };
 
-  vendorHash = "sha256-QBZnsURxLf3vmeh9qxEOJtSVAi1Ipr0jEbC/EmhL4q8=";
+  vendorHash = "sha256-9cywwX0vWrvbi3HGARxrjsObckGiGbJPRILe0ASgrGU=";
 
   php = phpPackage;
 
@@ -68,9 +68,8 @@ phpPackage.buildComposerProject rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  installPhase = ''
-    runHook preInstall
-
+  postInstall = ''
+    chmod -R u+w $out/share
     mv $out/share/php/librenms/* $out
     rm -r $out/share
 
@@ -117,8 +116,6 @@ phpPackage.buildComposerProject rec {
     ln -s ${dataDir}/rrd $out/rrd
     ln -s ${dataDir}/storage $out/storage
     ln -s ${dataDir}/cache $out/bootstrap/cache
-
-    runHook postInstall
   '';
 
   passthru = {
