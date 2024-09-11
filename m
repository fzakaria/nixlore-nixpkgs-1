From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/91] python312Packages.gemfileparser2: refactor
Date: Wed, 11 Sep 2024 15:12:46 +0000
Message-ID: <341208.patch.9d655d7c6b2e@nixpkgs.nixlore.dev>
In-Reply-To: <341208@nixpkgs.nixlore.dev>
References: <341208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341208/commits/9d655d7c6b2e9629c6991ff29953ca40f63cbb7c
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gemfileparser2/default.nix      | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/gemfileparser2/default.nix b/pkgs/development/python-modules/gemfileparser2/default.nix
index 5e0b6ea0db71..de981df2e4aa 100644
--- a/pkgs/development/python-modules/gemfileparser2/default.nix
+++ b/pkgs/development/python-modules/gemfileparser2/default.nix
@@ -4,13 +4,14 @@
   fetchPypi,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
   setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "gemfileparser2";
   version = "0.9.4";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -21,13 +22,10 @@ buildPythonPackage rec {
 
   dontConfigure = true;
 
-  postPatch = ''
-    # https://github.com/aboutcode-org/gemfileparser2/pull/8
-    substituteInPlace setup.cfg \
-      --replace ">=3.6.*" ">=3.6"
-  '';
-
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
