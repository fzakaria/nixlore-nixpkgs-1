From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cairosvg: add cli
Date: Mon, 23 Sep 2024 16:24:35 +0000
Message-ID: <343998.patch.d2300b891399@nixpkgs.nixlore.dev>
In-Reply-To: <343998@nixpkgs.nixlore.dev>
References: <343998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343998/commits/d2300b891399d111c02b291c8b037904895324a0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cairosvg/package.nix                 | 3 +++
 pkgs/development/python-modules/cairosvg/default.nix | 6 +++---
 2 files changed, 6 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ca/cairosvg/package.nix

diff --git a/pkgs/by-name/ca/cairosvg/package.nix b/pkgs/by-name/ca/cairosvg/package.nix
new file mode 100644
index 000000000000..c000927312c4
--- /dev/null
+++ b/pkgs/by-name/ca/cairosvg/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.cairosvg
diff --git a/pkgs/development/python-modules/cairosvg/default.nix b/pkgs/development/python-modules/cairosvg/default.nix
index a2f64cb79c99..0d81670d4493 100644
--- a/pkgs/development/python-modules/cairosvg/default.nix
+++ b/pkgs/development/python-modules/cairosvg/default.nix
@@ -50,12 +50,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "cairosvg" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://cairosvg.org";
     changelog = "https://github.com/Kozea/CairoSVG/releases/tag/${version}";
-    license = licenses.lgpl3Plus;
+    license = lib.licenses.lgpl3Plus;
     description = "SVG converter based on Cairo";
     mainProgram = "cairosvg";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.sarahec ];
   };
 }
