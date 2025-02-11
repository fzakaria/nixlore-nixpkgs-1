From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yamlfix: fix build
Date: Tue, 11 Feb 2025 00:47:19 +0000
Message-ID: <381031.patch.2a7576547647@nixpkgs.nixlore.dev>
In-Reply-To: <381031@nixpkgs.nixlore.dev>
References: <381031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381031/commits/2a7576547647f0c0885d74b7d8daf2e220bd0b66
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin maison to v1.4.3. since v2.0.0 contains a breaking change.
Closes #381020
---
 pkgs/development/python-modules/yamlfix/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/yamlfix/default.nix b/pkgs/development/python-modules/yamlfix/default.nix
index 432592060be3..b91cb7bb5b11 100644
--- a/pkgs/development/python-modules/yamlfix/default.nix
+++ b/pkgs/development/python-modules/yamlfix/default.nix
@@ -12,6 +12,17 @@
   ruyaml,
   setuptools,
 }:
+let
+  maison143 = maison.overridePythonAttrs (old: rec {
+    version = "1.4.3";
+    src = fetchFromGitHub {
+      owner = "dbatten5";
+      repo = "maison";
+      tag = "v${version}";
+      hash = "sha256-2hUmk91wr5o2cV3un2nMoXDG+3GT7SaIOKY+QaZY3nw=";
+    };
+  });
+in
 
 buildPythonPackage rec {
   pname = "yamlfix";
@@ -34,7 +45,7 @@ buildPythonPackage rec {
 
   dependencies = [
     click
-    maison
+    maison143
     ruyaml
   ];
 
