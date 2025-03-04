From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] appium: fix build, remove `build/` from gitignore
Date: Tue, 04 Mar 2025 12:49:31 +0000
Message-ID: <387005.patch.57797f3c9741@nixpkgs.nixlore.dev>
In-Reply-To: <387005@nixpkgs.nixlore.dev>
References: <387005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387005/commits/57797f3c97411f20bf86bd2a54d6e26aa5b499ca
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appium-unwrapped/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/appium-unwrapped/package.nix b/pkgs/by-name/ap/appium-unwrapped/package.nix
index 90cde51151c1..1825db5b2db2 100644
--- a/pkgs/by-name/ap/appium-unwrapped/package.nix
+++ b/pkgs/by-name/ap/appium-unwrapped/package.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, buildNpmPackage, yq-go, lib, nodejs, fetchpatch }:
+{ fetchFromGitHub, buildNpmPackage, yq-go, lib, nodejs }:
 let
   version = "2.16.2";
 in buildNpmPackage {
@@ -32,6 +32,10 @@ in buildNpmPackage {
     yq -iPo json '. + {"bin": {"appium":"packages/appium/index.js"}}' ./package.json
   '';
 
+  preInstall = ''
+    sed -i '/build/d' .gitignore
+  '';
+
   meta = {
     homepage = "https://appium.io";
     description = "Open-source automation framework that provides WebDriver-based automation possibilities for a wide range of different mobile, desktop and IoT platforms";
