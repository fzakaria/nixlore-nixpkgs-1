From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pysolfc: prepare html sources
Date: Sat, 13 Jul 2024 20:59:16 +0000
Message-ID: <326917.patch.ddf60d2d9dd0@nixpkgs.nixlore.dev>
In-Reply-To: <326917@nixpkgs.nixlore.dev>
References: <326917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326917/commits/ddf60d2d9dd03b099f3876bd9631d5b601782204
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that they can be installed later by setuptools.
A fixup on the previous commit.
---
 pkgs/by-name/py/pysolfc/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/py/pysolfc/package.nix b/pkgs/by-name/py/pysolfc/package.nix
index 7517232eb58a..7970388a1ff2 100644
--- a/pkgs/by-name/py/pysolfc/package.nix
+++ b/pkgs/by-name/py/pysolfc/package.nix
@@ -53,6 +53,21 @@ let
         --set-value ${placeholder "out"}/share/icons/pysol01.png data/pysol.desktop
     '';
 
+    preBuild = ''
+      export OLD_PYTHONPATH=$PYTHONPATH
+      export PYTHONPATH=$PYTHONPATH:''$(pwd)
+      pushd html-src
+      patchShebangs gen-html.py
+      chmod +x gen-html.py
+      ./gen-html.py
+      popd
+      cp -r html-src/images html-src/html
+      rm -rf data/html
+      mv html-src/html data
+      export PYTHONPATH=$OLD_PYTHONPATH
+      unset OLD_PYTHONPATH
+    '';
+
     postInstall = ''
       mkdir -p $out/share/PySolFC/cardsets
       cp -r ${sources.cardsets.src}/* $out/share/PySolFC/cardsets
