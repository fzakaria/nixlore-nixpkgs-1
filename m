From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flood-for-transmission: add floodSettings parameter
Date: Sun, 05 Jan 2025 20:28:54 +0000
Message-ID: <371241.patch.a44c86abe985@nixpkgs.nixlore.dev>
In-Reply-To: <371241@nixpkgs.nixlore.dev>
References: <371241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371241/commits/a44c86abe985789f27fcad51c1283ad38b3a0168
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/johman10/flood-for-transmission/pull/540 added
support for setting default values for the UI config options in
config.json. Add a `floodSettings` parameter to the derivation to
support generation of config.json in nixpkgs.
---
 pkgs/by-name/fl/flood-for-transmission/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
index a58982ca8f5d..dd30758f306c 100644
--- a/pkgs/by-name/fl/flood-for-transmission/package.nix
+++ b/pkgs/by-name/fl/flood-for-transmission/package.nix
@@ -1,9 +1,15 @@
 # To use this package, use: `services.transmission.webHome = pkgs.flood-for-transmission;`
+# The configuration [1] can be modified by overriding floodSettings:
+# pkgs.flood-for-transmission.override {
+#   floodSettings.SWITCH_COLORS = true;
+# };
+# [1]: https://github.com/johman10/flood-for-transmission?tab=readme-ov-file#beta-customization
 {
   lib,
   buildNpmPackage,
   fetchFromGitHub,
   nix-update-script,
+  floodSettings ? null,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -25,10 +31,15 @@ buildNpmPackage (finalAttrs: {
     runHook preInstall
 
     cp -r public $out
+    rm $out/config.json.defaults
 
     runHook postInstall
   '';
 
+  postInstall = lib.optionalString (floodSettings != null) ''
+    echo '${builtins.toJSON floodSettings}' > $out/config.json
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
