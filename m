From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bucketstore: fix build and update
Date: Tue, 27 Aug 2024 19:55:14 +0000
Message-ID: <337779.patch.f001cee1cfc9@nixpkgs.nixlore.dev>
In-Reply-To: <337779@nixpkgs.nixlore.dev>
References: <337779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337779/commits/f001cee1cfc91f013daa6dc50bebfd656f3ef285
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bucketstore/default.nix         | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/bucketstore/default.nix b/pkgs/development/python-modules/bucketstore/default.nix
index 46f29ff43e5e..285fbf15451b 100644
--- a/pkgs/development/python-modules/bucketstore/default.nix
+++ b/pkgs/development/python-modules/bucketstore/default.nix
@@ -6,26 +6,24 @@
   pytestCheckHook,
   boto3,
   moto,
+  poetry-core,
 }:
 
 buildPythonPackage rec {
   pname = "bucketstore";
-  version = "0.2.2";
-  format = "setuptools";
+  version = "0.3.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "jpetrucciani";
     repo = "bucketstore";
     rev = "refs/tags/${version}";
-    hash = "sha256-BtoyGqFbeBhGQeXnmeSfiuJLZtXFrK26WO0SDlAtKG4=";
+    hash = "sha256-WjweYFnlDEoR+TYzNgjPMdCLdUUEbdPROubov6kancc=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "version=__version__," 'version="${version}",'
-  '';
+  build-system = [ poetry-core ];
 
   propagatedBuildInputs = [ boto3 ];
 
