From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains-toolbox: add update script
Date: Thu, 10 Oct 2024 09:54:54 +0000
Message-ID: <347704.patch.1ca7aa23333d@nixpkgs.nixlore.dev>
In-Reply-To: <347704@nixpkgs.nixlore.dev>
References: <347704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347704/commits/1ca7aa23333dd594f4e072948badbce316b282a2
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index 01c82469f5ed..71d8fc98c0e2 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -6,6 +6,8 @@
 , runCommand
 , appimageTools
 , icu
+, genericUpdater
+, writeShellScript
 }:
 let
   pname = "jetbrains-toolbox";
@@ -58,6 +60,13 @@ stdenv.mkDerivation {
   # Disabling the tests, this seems to be very difficult to test this app.
   doCheck = false;
 
+  passthru.updateScript = genericUpdater {
+    versionLister = writeShellScript "jetbrains-toolbox-versionLister" ''
+      curl -Ls 'https://data.services.jetbrains.com/products?code=TBA&release.type=release' \
+        | jq -r '.[] | .releases | flatten[] | .build'
+    '';
+  };
+
   meta = with lib; {
     description = "Jetbrains Toolbox";
     homepage = "https://jetbrains.com/";
