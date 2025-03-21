From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.odc-stac: fix broken import
Date: Fri, 21 Mar 2025 23:13:28 +0000
Message-ID: <391973.patch.fc89becbc694@nixpkgs.nixlore.dev>
In-Reply-To: <391973@nixpkgs.nixlore.dev>
References: <391973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391973/commits/fc89becbc694ca34e9caf6627743efbc5634d89a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dask/dask/issues/11843
---
 pkgs/development/python-modules/odc-stac/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/odc-stac/default.nix b/pkgs/development/python-modules/odc-stac/default.nix
index a5d9f8f94b31..5a55132db317 100644
--- a/pkgs/development/python-modules/odc-stac/default.nix
+++ b/pkgs/development/python-modules/odc-stac/default.nix
@@ -39,6 +39,15 @@ buildPythonPackage rec {
     hash = "sha256-uudBzxVGt3RW4ppDrFYfA9LMa2xPfs3FTBzVS19FjB4=";
   };
 
+  # ImportError: cannot import name 'quote' from 'dask.base'
+  # https://github.com/dask/dask/issues/11843
+  postPatch = ''
+    substituteInPlace odc/loader/_builder.py \
+      --replace-fail \
+        "from dask.base import quote, tokenize" \
+        "from dask.base import tokenize; from dask.core import quote"
+  '';
+
   build-system = [
     setuptools
   ];
