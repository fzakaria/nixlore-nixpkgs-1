From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.yaspin: fix build, set pyproject = true
Date: Tue, 05 Nov 2024 14:26:57 +0000
Message-ID: <353838.patch.0004c3c898ea@nixpkgs.nixlore.dev>
In-Reply-To: <353838@nixpkgs.nixlore.dev>
References: <353838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353838/commits/0004c3c898ea34508594a30cf0b16ab87a83237c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yaspin/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/yaspin/default.nix b/pkgs/development/python-modules/yaspin/default.nix
index 9d9bee3a2857..40ad8de8ef30 100644
--- a/pkgs/development/python-modules/yaspin/default.nix
+++ b/pkgs/development/python-modules/yaspin/default.nix
@@ -12,20 +12,24 @@
 buildPythonPackage rec {
   pname = "yaspin";
   version = "3.1.0";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "pavdmyt";
-    repo = pname;
+    repo = "yaspin";
     rev = "refs/tags/v${version}";
     hash = "sha256-4IWaAPqzGri7V8X2gL607F5GlWfIFDlBBpDwSe4sz9I=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [ termcolor ];
+  dependencies = [ termcolor ];
+
+  pythonRelaxDeps = [
+    "termcolor"
+  ];
 
   nativeCheckInputs = [
     pytest-xdist
