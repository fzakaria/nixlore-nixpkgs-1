From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.color: 0.2.0 -> 0.3.0 Changelog: https://github.com/anuragsoni/color/releases/tag/0.3.0 Diff: https://github.com/anuragsoni/color/compare/0.2.0...0.3.0
Date: Sat, 01 Feb 2025 14:05:27 +0000
Message-ID: <378550.patch.486b5f0db495@nixpkgs.nixlore.dev>
In-Reply-To: <378550@nixpkgs.nixlore.dev>
References: <378550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378550/commits/486b5f0db4950cf83ce2d52cb6cb0ecc0b72ca82
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/color/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/color/default.nix b/pkgs/development/ocaml-modules/color/default.nix
index 53a1c5273f8c..dee46cedade1 100644
--- a/pkgs/development/ocaml-modules/color/default.nix
+++ b/pkgs/development/ocaml-modules/color/default.nix
@@ -1,20 +1,21 @@
 {
   lib,
-  fetchurl,
+  fetchFromGitHub,
   buildDunePackage,
   gg,
 }:
 
 buildDunePackage rec {
   pname = "color";
-  version = "0.2.0";
+  version = "0.3.0";
 
-  useDune2 = true;
-  minimalOCamlVersion = "4.05";
+  minimalOCamlVersion = "4.08";
 
-  src = fetchurl {
-    url = "https://github.com/anuragsoni/color/releases/download/${version}/color-${version}.tbz";
-    sha256 = "0wg3a36i1a7fnz5pf57qzbdghwr6dzp7nnxyrz9m9765lxsn65ph";
+  src = fetchFromGitHub {
+    owner = "anuragsoni";
+    repo = "color";
+    tag = version;
+    hash = "sha256-MuCzQsTOz31iQVrwg6WosWjj15730X6D1q6+eeApcmQ=";
   };
 
   propagatedBuildInputs = [
