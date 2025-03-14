From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pglive: 0.8.2 -> 0.8.3
Date: Fri, 14 Mar 2025 01:39:23 +0000
Message-ID: <389706.patch.5594a2d9cf47@nixpkgs.nixlore.dev>
In-Reply-To: <389706@nixpkgs.nixlore.dev>
References: <389706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389706/commits/5594a2d9cf470ea16235aceeee289d9292eb4336
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pglive/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pglive/default.nix b/pkgs/development/python-modules/pglive/default.nix
index d937e67d5c51..bbdedb2590b7 100644
--- a/pkgs/development/python-modules/pglive/default.nix
+++ b/pkgs/development/python-modules/pglive/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pglive";
-  version = "0.8.2";
+  version = "0.8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "domarm-comat";
     repo = "pglive";
-    rev = "76185c40850b607d9a83843292748463fcaa8089";
-    hash = "sha256-/z4hpWqxW4WkHa9SXfu7UXHoNrVpbqR7+YbsRQUuEA8=";
+    tag = "v${version}";
+    hash = "sha256-JZ/XfNtGGrlNY/NN+OrN9RlI3ZK/TFNP7SZxNaEm38A=";
   };
 
   build-system = [
@@ -44,7 +44,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pglive" ];
 
   meta = {
-    changelog = "https://github.com/domarm-comat/pglive/releases/tag/v${version}";
+    changelog = "https://github.com/domarm-comat/pglive/releases/tag/${src.tag}";
     description = "Live plot for PyqtGraph";
     homepage = "https://github.com/domarm-comat/pglive";
     license = lib.licenses.mit;
