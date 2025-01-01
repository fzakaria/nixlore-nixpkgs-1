From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pygments-better-html: refactor
Date: Wed, 01 Jan 2025 05:17:04 +0000
Message-ID: <369864.patch.5c1cbe1bd9ce@nixpkgs.nixlore.dev>
In-Reply-To: <369864@nixpkgs.nixlore.dev>
References: <369864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369864/commits/5c1cbe1bd9ce4ff8cfafb72d45143cabfb1a1250
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pygments-better-html/default.nix          | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pygments-better-html/default.nix b/pkgs/development/python-modules/pygments-better-html/default.nix
index 488126dbe18d..d58dabf269a1 100644
--- a/pkgs/development/python-modules/pygments-better-html/default.nix
+++ b/pkgs/development/python-modules/pygments-better-html/default.nix
@@ -2,31 +2,34 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   pygments,
-  isPy3k,
 }:
 
 buildPythonPackage rec {
-  pname = "pygments_better_html";
+  pname = "pygments-better-html";
   version = "0.1.5";
-  disabled = !isPy3k;
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "pygments_better_html";
+    inherit version;
     hash = "sha256-SLAe5ubIGEchUNoHCct6CWisBja3WNEfpE48v9CTzPQ=";
   };
 
-  propagatedBuildInputs = [ pygments ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pygments ];
 
   # has no tests
   doCheck = false;
 
   pythonImportsCheck = [ "pygments_better_html" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/Kwpolska/pygments_better_html";
     description = "Improved line numbering for Pygments’ HTML formatter";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ hexa ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ hexa ];
   };
 }
