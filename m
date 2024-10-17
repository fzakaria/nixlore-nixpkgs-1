From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greetd.tuigreet: add man page
Date: Thu, 17 Oct 2024 01:51:04 +0000
Message-ID: <349180.patch.fc6f12b97848@nixpkgs.nixlore.dev>
In-Reply-To: <349180@nixpkgs.nixlore.dev>
References: <349180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349180/commits/fc6f12b97848aec765ee84f0dfdc110851024316
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/greetd/tuigreet.nix      | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/display-managers/greetd/tuigreet.nix b/pkgs/applications/display-managers/greetd/tuigreet.nix
index 11ca43c61436..39e6d482f2c0 100644
--- a/pkgs/applications/display-managers/greetd/tuigreet.nix
+++ b/pkgs/applications/display-managers/greetd/tuigreet.nix
@@ -1,8 +1,11 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-}:
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
 
+  installShellFiles,
+  scdoc,
+}:
 rustPlatform.buildRustPackage rec {
   pname = "tuigreet";
   version = "0.9.1";
@@ -16,6 +19,16 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-RkJjAmZ++4nc/lLh8g0LxGq2DjZGxQEjFOl8Yzx116A=";
 
+  nativeBuildInputs = [
+    installShellFiles
+    scdoc
+  ];
+
+  postInstall = ''
+    scdoc < contrib/man/tuigreet-1.scd > tuigreet.1
+    installManPage tuigreet.1
+  '';
+
   meta = {
     description = "Graphical console greeter for greetd";
     homepage = "https://github.com/apognu/tuigreet";
