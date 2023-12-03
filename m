From: "Jens Binkert" <ce2ca564-cdcd-41b1-b015-6d19edf15a71@8shield.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Adding dbus (secret manager) and app indicator
Date: Sun, 03 Dec 2023 13:54:40 +0000
Message-ID: <271871.patch.93a0b21b8212@nixpkgs.nixlore.dev>
In-Reply-To: <271871@nixpkgs.nixlore.dev>
References: <271871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271871/commits/93a0b21b821255926c2b3fa93398d7171b0943a0
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cryptomator/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
index f3f6ab99aa37..c80be56319f1 100644
--- a/pkgs/tools/security/cryptomator/default.nix
+++ b/pkgs/tools/security/cryptomator/default.nix
@@ -1,19 +1,17 @@
 { lib, stdenv, fetchFromGitHub
 , autoPatchelfHook
 , fuse3
-, maven, jdk21, makeShellWrapper, glib, wrapGAppsHook
+, maven, jdk, makeShellWrapper, glib, wrapGAppsHook
 , libayatana-appindicator
 }:
 
 
 let
-  jdk = jdk21 .override (lib.optionalAttrs stdenv.isLinux {
-    enableJavaFX = true;
-  });
   mavenJdk = maven.override {
-    inherit jdk;
+    jdk = jdk;
   };
 in
+assert stdenv.isLinux; # better than `called with unexpected argument 'enableJavaFX'`
 mavenJdk.buildMavenPackage rec {
   pname = "cryptomator";
   version = "1.11.0";
