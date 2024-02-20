From: "Thomas Heijligen" <src@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.e3-core: Update formating
Date: Tue, 20 Feb 2024 19:05:22 +0000
Message-ID: <290238.patch.9d68cb27507b@nixpkgs.nixlore.dev>
In-Reply-To: <290238@nixpkgs.nixlore.dev>
References: <290238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290238/commits/9d68cb27507b9a68634efd077cf225c2d74a8c8a
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use single line for list items
---
 .../python-modules/e3-core/default.nix        | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/e3-core/default.nix b/pkgs/development/python-modules/e3-core/default.nix
index 95759b6a096c..0fea7959c9f3 100644
--- a/pkgs/development/python-modules/e3-core/default.nix
+++ b/pkgs/development/python-modules/e3-core/default.nix
@@ -34,16 +34,27 @@ buildPythonPackage rec {
     hash = "sha256-4StHOJldfeqApdF6D14Euzg9HvZ2e7G4/OQ0UrEbEIw=";
   };
 
-  patches = [ ./0001-use-distro-over-ld.patch ];
+  patches = [
+    ./0001-use-distro-over-ld.patch
+  ];
 
-  nativeBuildInputs = [ setuptools ];
+  nativeBuildInputs = [
+    setuptools
+  ];
 
   propagatedBuildInputs = [
-    colorama pyyaml python-dateutil requests requests-toolbelt tqdm stevedore
+    colorama
+    pyyaml
+    python-dateutil
+    requests
+    requests-toolbelt
+    tqdm
+    stevedore
   ] ++ lib.optional stdenv.isLinux [
     # See setup.py:24. These are required only on Linux. Darwin has its own set
     # of requirements.
-    psutil distro
+    psutil
+    distro
   ];
 
   pythonImportsCheck = [ "e3" ];
