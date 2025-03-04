From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] appium: now accepts extraPackages
Date: Tue, 04 Mar 2025 12:49:32 +0000
Message-ID: <387005.patch.9d7dedf7642a@nixpkgs.nixlore.dev>
In-Reply-To: <387005@nixpkgs.nixlore.dev>
References: <387005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387005/commits/9d7dedf7642aab27192491b822bf00d56509fbac
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appium/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/appium/package.nix b/pkgs/by-name/ap/appium/package.nix
index b775a2494109..3a584f0550b9 100644
--- a/pkgs/by-name/ap/appium/package.nix
+++ b/pkgs/by-name/ap/appium/package.nix
@@ -7,6 +7,7 @@
   # default to the 2 most used drivers
 , drivers ? with nodePackages; [ (callPackage ./extensions/appium-uiautomator2-driver {}) (callPackage ./extensions/appium-xcuitest-driver {}) ]
 , plugins ? []
+, extraPackages ? []
 , callPackage
 }:
 let
@@ -25,7 +26,9 @@ stdenvNoCC.mkDerivation {
 
   nativeBuildInputs = [ makeWrapper nodejs ];
 
-  installPhase = ''
+  installPhase = let
+    binPath = lib.makeBinPath extraPackages;
+  in ''
     runHook preInstall
 
     mkdir -p $out/node_modules/.cache/appium
@@ -35,6 +38,7 @@ stdenvNoCC.mkDerivation {
     node ${./build-extensions-yaml.mjs} ${lib.concatStringsSep " " extensionPaths} > $out/node_modules/.cache/appium/extensions.yaml
 
     makeWrapper ${appium-unwrapped}/bin/appium $out/bin/appium \
+      --prefix PATH : ${lib.escapeShellArg binPath} \
       --set APPIUM_HOME $out
 
     runHook postInstall
