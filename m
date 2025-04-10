From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] onboard: Fix hunspell warning
Date: Thu, 10 Apr 2025 21:59:12 +0000
Message-ID: <397817.patch.42a03465e450@nixpkgs.nixlore.dev>
In-Reply-To: <397817@nixpkgs.nixlore.dev>
References: <397817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397817/commits/42a03465e45059069e85e27af1046aa038bca9ee
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onboard/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/on/onboard/package.nix b/pkgs/by-name/on/onboard/package.nix
index 7a2e35306d84..5dae5e0dace6 100644
--- a/pkgs/by-name/on/onboard/package.nix
+++ b/pkgs/by-name/on/onboard/package.nix
@@ -15,7 +15,6 @@
   gtk3,
   hunspell,
   hunspellDicts,
-  hunspellWithDicts,
   intltool,
   isocodes,
   libappindicator-gtk3,
@@ -33,14 +32,11 @@
 
 let
 
-  customHunspell = hunspellWithDicts [
-    hunspellDicts.en-us
-  ];
+  customHunspell = hunspell.withDicts (di: [ di.en-us ]);
 
   majorVersion = "1.4";
 
 in
-
 python3.pkgs.buildPythonApplication rec {
   pname = "onboard";
   version = "${majorVersion}.1";
@@ -51,9 +47,7 @@ python3.pkgs.buildPythonApplication rec {
   };
 
   patches = [
-    (replaceVars ./fix-paths.patch {
-      inherit mousetweaks;
-    })
+    (replaceVars ./fix-paths.patch { inherit mousetweaks; })
     # Allow loading hunspell dictionaries installed in NixOS system path
     ./hunspell-use-xdg-datadirs.patch
 
@@ -108,9 +102,7 @@ python3.pkgs.buildPythonApplication rec {
     systemd
   ];
 
-  propagatedUserEnvPkgs = [
-    dconf
-  ];
+  propagatedUserEnvPkgs = [ dconf ];
 
   nativeCheckInputs = [
     # for Onboard.SpellChecker.aspell_cmd doctests
