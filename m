From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] python312Packages.contourpy: don't propagate numpy_1
Date: Fri, 30 Aug 2024 06:40:55 +0000
Message-ID: <338334.patch.1cc17b7ee2e5@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334/commits/1cc17b7ee2e53ee08a74b492f0dab90f62b6f1d1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/contourpy/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/contourpy/default.nix b/pkgs/development/python-modules/contourpy/default.nix
index 4d668412f674..a3dbba5cd494 100644
--- a/pkgs/development/python-modules/contourpy/default.nix
+++ b/pkgs/development/python-modules/contourpy/default.nix
@@ -46,7 +46,9 @@ let
       pybind11
     ];
 
-    propagatedBuildInputs = [ numpy ];
+    # Intentionally not propagating it, so users will be able to use either
+    # numpy_1 or numpy_2
+    buildInputs = [ numpy ];
 
     passthru.optional-depdendencies = {
       bokeh = [
