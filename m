From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pyditz: remove testPhase
Date: Mon, 28 Oct 2024 07:13:21 +0000
Message-ID: <351822.patch.ce50474f660b@nixpkgs.nixlore.dev>
In-Reply-To: <351822@nixpkgs.nixlore.dev>
References: <351822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351822/commits/ce50474f660bfaaf55cefbdf1e30685e1b156641
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyditz/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/py/pyditz/package.nix b/pkgs/by-name/py/pyditz/package.nix
index 94bc62492232..4e8da8bb296b 100644
--- a/pkgs/by-name/py/pyditz/package.nix
+++ b/pkgs/by-name/py/pyditz/package.nix
@@ -7,26 +7,27 @@
 python3Packages.buildPythonApplication rec {
   pname = "pyditz";
   version = "0.11";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-2gNlrpBk4wxKJ1JvsNeoAv2lyGUc2mmQ0Xvn7eiaJVE=";
   };
-  nativeBuildInputs = with python3Packages; [ setuptools-scm ];
-  propagatedBuildInputs = with python3Packages; [
+
+  build-system = with python3Packages; [ setuptools-scm ];
+
+  dependencies = with python3Packages; [
     pyyaml
     six
     jinja2
     cerberus
   ];
 
-  nativeCheckInputs = with python3Packages; [ unittestCheckHook ];
-
-  meta = with lib; {
-    homepage = "https://pypi.org/project/pyditz/";
+  meta = {
+    homepage = "https://hg.sr.ht/~zondo/pyditz";
     description = "Drop-in replacement for the Ditz distributed issue tracker";
-    maintainers = [ maintainers.ilikeavocadoes ];
-    license = licenses.lgpl2;
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ ilikeavocadoes ];
+    license = lib.licenses.lgpl2Plus;
+    platforms = lib.platforms.linux;
   };
 }
