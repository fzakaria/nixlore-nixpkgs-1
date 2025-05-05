From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyprof2calltree: clean up meta
Date: Mon, 05 May 2025 10:32:42 +0000
Message-ID: <404335.patch.5e346e3fb4b0@nixpkgs.nixlore.dev>
In-Reply-To: <404335@nixpkgs.nixlore.dev>
References: <404335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404335/commits/5e346e3fb4b0e31d35f1dff5027c9539dc7ac4e6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyprof2calltree/default.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyprof2calltree/default.nix b/pkgs/development/python-modules/pyprof2calltree/default.nix
index bcc3f5e82dfb..5fabbfe67cb5 100644
--- a/pkgs/development/python-modules/pyprof2calltree/default.nix
+++ b/pkgs/development/python-modules/pyprof2calltree/default.nix
@@ -21,12 +21,12 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  meta = with lib; {
+  meta = {
     description = "Help visualize profiling data from cProfile with kcachegrind and qcachegrind";
     mainProgram = "pyprof2calltree";
     homepage = "https://github.com/pwaller/pyprof2calltree";
-    changelog = "https://github.com/pwaller/pyprof2calltree/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sfrijters ];
+    changelog = "https://github.com/pwaller/pyprof2calltree/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sfrijters ];
   };
 }
