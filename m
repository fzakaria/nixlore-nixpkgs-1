From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.vega-datasets: remove with statements
Date: Fri, 16 Aug 2024 21:30:04 +0000
Message-ID: <335232.patch.49ddbfef6cff@nixpkgs.nixlore.dev>
In-Reply-To: <335232@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232/commits/49ddbfef6cffcf03fc0e5d3ce8b5600b65af0135
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vega-datasets/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/vega-datasets/default.nix b/pkgs/development/python-modules/vega-datasets/default.nix
index 09da2c1f0792..b7de5f6c1b65 100644
--- a/pkgs/development/python-modules/vega-datasets/default.nix
+++ b/pkgs/development/python-modules/vega-datasets/default.nix
@@ -29,14 +29,13 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "vega_datasets" ];
 
   meta =
-    with lib;
     let
-      tag = removeSuffix ".0" "v${version}";
+      tag = lib.removeSuffix ".0" "v${version}";
     in
     {
       description = "Python package for offline access to vega datasets";
       homepage = "https://github.com/altair-viz/vega_datasets";
       changelog = "https://github.com/altair-viz/vega_datasets/blob/${tag}/CHANGES.md";
-      license = licenses.mit;
+      license = lib.licenses.mit;
     };
 }
