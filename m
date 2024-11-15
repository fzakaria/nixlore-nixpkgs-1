From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytest-examples: drop ruff patch
Date: Fri, 15 Nov 2024 22:43:26 +0000
Message-ID: <356296.patch.098ac197479d@nixpkgs.nixlore.dev>
In-Reply-To: <356296@nixpkgs.nixlore.dev>
References: <356296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356296/commits/098ac197479df6cbd3b11266a333aabfdf540311
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ruff is now available as a python package to locate the binary
---
 .../python-modules/pytest-examples/default.nix     | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-examples/default.nix b/pkgs/development/python-modules/pytest-examples/default.nix
index 212e730c5cae..7dceee2c8170 100644
--- a/pkgs/development/python-modules/pytest-examples/default.nix
+++ b/pkgs/development/python-modules/pytest-examples/default.nix
@@ -25,26 +25,22 @@ buildPythonPackage rec {
     hash = "sha256-R0gSWQEGMkJhkeXImyris2wzqjJ0hC3zO0voEdhWLoY=";
   };
 
-  postPatch = ''
-    # ruff binary is used directly, the ruff Python package is not needed
-    substituteInPlace pytest_examples/lint.py \
-      --replace-fail "'ruff'" "'${lib.getExe ruff}'"
-  '';
-
-  pythonRemoveDeps = [ "ruff" ];
-
   patches = [
     (fetchpatch2 {
       url = "https://github.com/pydantic/pytest-examples/pull/37.patch";
       hash = "sha256-SISZl2mTDrazQjlwtS9c/dkfY05VKapkdvCmfB0/cQU=";
     })
+    (fetchpatch2 {
+      url = "https://github.com/pydantic/pytest-examples/pull/41.patch";
+      hash = "sha256-E8j8clAUZEJo0ZXBS8VaaoT4krEVdfPIaVC94kFKO0c=";
+    })
   ];
 
   build-system = [
     hatchling
   ];
 
-  buildInputs = [ pytest ];
+  buildInputs = [ pytest ruff ];
 
   dependencies = [ black ];
 
