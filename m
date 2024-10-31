From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.ax-platform: add missing test dependency sqlalchemy; disable failing test
Date: Thu, 31 Oct 2024 14:21:17 +0000
Message-ID: <352613.patch.afd185164c5c@nixpkgs.nixlore.dev>
In-Reply-To: <352613@nixpkgs.nixlore.dev>
References: <352613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352613/commits/afd185164c5cb0202fe6234c30e1e5c5ae9d5354
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ax-platform/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ax-platform/default.nix b/pkgs/development/python-modules/ax-platform/default.nix
index 495a13a43b91..7f98a4978249 100644
--- a/pkgs/development/python-modules/ax-platform/default.nix
+++ b/pkgs/development/python-modules/ax-platform/default.nix
@@ -62,6 +62,7 @@ buildPythonPackage rec {
     "--ignore=ax/core/tests/test_utils.py"
     "--ignore=ax/early_stopping/tests/test_strategies.py"
     # broken with sqlalchemy 2
+    "--ignore=ax/core/tests/test_experiment.py"
     "--ignore=ax/service/tests/test_ax_client.py"
     "--ignore=ax/service/tests/test_scheduler.py"
     "--ignore=ax/service/tests/test_with_db_settings_base.py"
@@ -79,11 +80,11 @@ buildPythonPackage rec {
   ];
   pythonImportsCheck = [ "ax" ];
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/facebook/Ax/releases/tag/${version}";
     description = "Ax is an accessible, general-purpose platform for understanding, managing, deploying, and automating adaptive experiments";
     homepage = "https://ax.dev/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ veprbl ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ veprbl ];
   };
 }
