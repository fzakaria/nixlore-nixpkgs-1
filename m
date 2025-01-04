From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.guppy3: refactor
Date: Sat, 04 Jan 2025 21:40:31 +0000
Message-ID: <370979.patch.a2ef3447f1a7@nixpkgs.nixlore.dev>
In-Reply-To: <370979@nixpkgs.nixlore.dev>
References: <370979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370979/commits/a2ef3447f1a7e1dd4c082aac6e3a4d9f6e3e89f8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/guppy3/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/guppy3/default.nix b/pkgs/development/python-modules/guppy3/default.nix
index bd0c90ea8665..7a4ea114b931 100644
--- a/pkgs/development/python-modules/guppy3/default.nix
+++ b/pkgs/development/python-modules/guppy3/default.nix
@@ -16,23 +16,24 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "zhuyifei1999";
-    repo = pname;
+    repo = "guppy3";
     tag = "v${version}";
     hash = "sha256-hgJcy4DRfZL50dCcRv2a6GJPDabsUMfDtq7HCXXYYz8=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ tkinter ];
+  dependencies = [ tkinter ];
 
   # Tests are starting a Tkinter GUI
   doCheck = false;
+
   pythonImportsCheck = [ "guppy" ];
 
   meta = with lib; {
     description = "Python Programming Environment & Heap analysis toolset";
     homepage = "https://zhuyifei1999.github.io/guppy3/";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
