From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plover.stable: move deprication behinde allowAliases
Date: Thu, 03 Apr 2025 15:40:44 +0000
Message-ID: <395787.patch.2ba55c4a167a@nixpkgs.nixlore.dev>
In-Reply-To: <395787@nixpkgs.nixlore.dev>
References: <395787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395787/commits/2ba55c4a167ada12d6a67eb6b5ab10b22052904c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/plover/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index 24c14969970f..89c32a27b7ce 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  config,
   fetchFromGitHub,
   python3Packages,
   wmctrl,
@@ -8,8 +9,6 @@
 }:
 
 {
-  stable = throw "plover.stable was removed because it used Python 2. Use plover.dev instead."; # added 2022-06-05
-
   dev =
     with python3Packages;
     mkDerivationWith buildPythonPackage rec {
@@ -58,3 +57,6 @@
       '';
     };
 }
+// lib.optionalAttrs config.allowAliases {
+  stable = throw "plover.stable was removed because it used Python 2. Use plover.dev instead."; # added 2022-06-05
+}
