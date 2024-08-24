From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/39] python312Packages.pymetar: modernize
Date: Sat, 24 Aug 2024 00:37:13 +0000
Message-ID: <336899.patch.03ccee2fa430@nixpkgs.nixlore.dev>
In-Reply-To: <336899@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899/commits/03ccee2fa430e7f8e73f32643b85054f7c520bc1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymetar/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pymetar/default.nix b/pkgs/development/python-modules/pymetar/default.nix
index 3d4ba5a05089..f8657ddfcbf2 100644
--- a/pkgs/development/python-modules/pymetar/default.nix
+++ b/pkgs/development/python-modules/pymetar/default.nix
@@ -4,26 +4,29 @@
   buildPythonPackage,
   isPy3k,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pymetar";
   version = "1.4";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "48dbe6c4929961021cb61e49bb9e0605b54c4b61b9fb9ade51076705a08ecd54";
+    hash = "sha256-SNvmxJKZYQIcth5Ju54GBbVMS2G5+5reUQdnBaCOzVQ=";
   };
 
+  build-system = [ setuptools ];
+
   checkPhase = ''
     cd testing/smoketest
     tar xzf reports.tgz
     mkdir logs
     patchShebangs runtests.sh
-    substituteInPlace runtests.sh --replace "break" "exit 1"  # fail properly
+    substituteInPlace runtests.sh --replace-fail "break" "exit 1"  # fail properly
     export PYTHONPATH="$PYTHONPATH:$out/${python.sitePackages}"
     ./runtests.sh
   '';
