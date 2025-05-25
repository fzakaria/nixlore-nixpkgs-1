From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kwrite: init
Date: Sun, 25 May 2025 04:55:38 +0000
Message-ID: <410708.patch.980a03b2e884@nixpkgs.nixlore.dev>
In-Reply-To: <410708@nixpkgs.nixlore.dev>
References: <410708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410708/commits/980a03b2e884996226a28eebacbd71b191104a02
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This splits the 'kdePackages.kate' derivation into one derivation that
builds 'kate' while patching out 'kwrite', and another that does the
opposite. This reduces the overall closure size of either derivation,
and allows us to follow in Fedora's footsteps and ship our Plasma module
with only one text editor.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/kde/gear/default.nix      |  1 +
 pkgs/kde/gear/kate/default.nix | 36 +++++++++++++++++++++++++++++++++-
 2 files changed, 36 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/default.nix b/pkgs/kde/gear/default.nix
index b15d0b0ec644..a0b5d188ea33 100644
--- a/pkgs/kde/gear/default.nix
+++ b/pkgs/kde/gear/default.nix
@@ -196,6 +196,7 @@
   kweather = callPackage ./kweather { };
   kweathercore = callPackage ./kweathercore { };
   kwordquiz = callPackage ./kwordquiz { };
+  kwrite = callPackage ./kate { project = "kwrite"; };
   libgravatar = callPackage ./libgravatar { };
   libkcddb = callPackage ./libkcddb { };
   libkcompactdisc = callPackage ./libkcompactdisc { };
diff --git a/pkgs/kde/gear/kate/default.nix b/pkgs/kde/gear/kate/default.nix
index 622787ac3877..f7019fefc047 100644
--- a/pkgs/kde/gear/kate/default.nix
+++ b/pkgs/kde/gear/kate/default.nix
@@ -1,4 +1,38 @@
-{ mkKdeDerivation }:
+{
+  lib,
+  mkKdeDerivation,
+  project ? "kate",
+}:
+let
+  inherit (lib) assertOneOf optionalString;
+in
+assert assertOneOf "project" project [
+  "kate"
+  "kwrite"
+];
 mkKdeDerivation {
   pname = "kate";
+
+  postPatch =
+    optionalString (project == "kate") ''
+      substituteInPlace doc/CMakeLists.txt --replace-fail 'ecm_optional_add_subdirectory(kwrite)' '''
+      substituteInPlace apps/CMakeLists.txt --replace-fail 'ecm_optional_add_subdirectory(kwrite)' '''
+      for i in $(find 'po' -path '*/docs/*' -type d -name kwrite); do
+        rm -rfv $i
+      done
+    ''
+    + optionalString (project == "kwrite") ''
+      substituteInPlace doc/CMakeLists.txt --replace-fail 'ecm_optional_add_subdirectory(kate)' '''
+      substituteInPlace doc/CMakeLists.txt --replace-fail 'ecm_optional_add_subdirectory(katepart)' '''
+      substituteInPlace apps/CMakeLists.txt --replace-fail 'ecm_optional_add_subdirectory(kate)' '''
+      substituteInPlace CMakeLists.txt --replace-fail 'ecm_optional_add_subdirectory(addons)' '''
+      for i in $(find 'po' -path '*/docs/*' -type d \( -name katepart -o -name kate \)); do
+        rm -rfv $i
+      done
+    '';
+
+  meta = {
+    mainProgram = project;
+    maintainers = with lib.maintainers; [ sigmasquadron ];
+  };
 }
