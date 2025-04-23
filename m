From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fontconfig: add versionCheckHook
Date: Wed, 23 Apr 2025 06:30:28 +0000
Message-ID: <401037.patch.227188afb014@nixpkgs.nixlore.dev>
In-Reply-To: <401037@nixpkgs.nixlore.dev>
References: <401037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401037/commits/227188afb014f039e1753be181136b706eca8816
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index bf1dc0aeac8b..88c9a4eca9db 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -10,6 +10,7 @@
   gperf,
   dejavu_fonts,
   autoreconfHook,
+  versionCheckHook,
   testers,
   nix-update-script,
 }:
@@ -90,6 +91,13 @@ stdenv.mkDerivation (finalAttrs: {
     mv fonts.conf.tmp $out/etc/fonts/fonts.conf
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "bin"}/bin/fc-list";
+  versionCheckProgramArg = "--version";
+
   passthru = {
     tests = {
       pkg-config = testers.hasPkgConfigModules {
