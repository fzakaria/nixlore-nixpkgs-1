From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.macfsevents: use new apple sdk pattern
Date: Sun, 19 Jan 2025 13:05:05 +0000
Message-ID: <375046.patch.11c33d83eacb@nixpkgs.nixlore.dev>
In-Reply-To: <375046@nixpkgs.nixlore.dev>
References: <375046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375046/commits/11c33d83eacbc79ab2d421b876e6280bad21effe
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/macfsevents/default.nix | 7 -------
 pkgs/top-level/python-packages.nix                      | 4 +---
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/macfsevents/default.nix b/pkgs/development/python-modules/macfsevents/default.nix
index e240f96929d1..65a086fae242 100644
--- a/pkgs/development/python-modules/macfsevents/default.nix
+++ b/pkgs/development/python-modules/macfsevents/default.nix
@@ -2,8 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  CoreFoundation,
-  CoreServices,
 }:
 
 buildPythonPackage rec {
@@ -18,11 +16,6 @@ buildPythonPackage rec {
 
   patches = [ ./fix-packaging.patch ];
 
-  buildInputs = [
-    CoreFoundation
-    CoreServices
-  ];
-
   # Some tests fail under nix build directory
   doCheck = false;
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad9734cfcfd0..215a204dc88f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7860,9 +7860,7 @@ self: super: with self; {
 
   macaddress = callPackage ../development/python-modules/macaddress{ };
 
-  macfsevents = callPackage ../development/python-modules/macfsevents {
-    inherit (pkgs.darwin.apple_sdk.frameworks) CoreFoundation CoreServices;
-  };
+  macfsevents = callPackage ../development/python-modules/macfsevents { };
 
   macholib = callPackage ../development/python-modules/macholib { };
 
