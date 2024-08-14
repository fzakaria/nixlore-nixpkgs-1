From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pygmars: refactor
Date: Wed, 14 Aug 2024 16:03:44 +0000
Message-ID: <334653.patch.ec4876b18ec5@nixpkgs.nixlore.dev>
In-Reply-To: <334653@nixpkgs.nixlore.dev>
References: <334653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334653/commits/ec4876b18ec56339e9428327fa67d21cb065e1a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygmars/default.nix            | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pygmars/default.nix b/pkgs/development/python-modules/pygmars/default.nix
index 0418e9568904..5536490860d1 100644
--- a/pkgs/development/python-modules/pygmars/default.nix
+++ b/pkgs/development/python-modules/pygmars/default.nix
@@ -5,31 +5,26 @@
   pytestCheckHook,
   setuptools-scm,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pygmars";
   version = "0.8.1";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "nexB";
-    repo = pname;
+    repo = "pygmars";
     rev = "refs/tags/v${version}";
     hash = "sha256-RwAZ1ZLh0zgGshSv7LleBHMotKapDFtD69ptqQnr0EA=";
   };
 
-  postPatch = ''
-    # https://github.com/nexB/pygmars/pull/9
-    substituteInPlace setup.cfg \
-      --replace ">=3.6.*" ">=3.6"
-  '';
-
   dontConfigure = true;
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
