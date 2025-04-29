From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honcho: 1.1.0 -> 2.0.0
Date: Tue, 29 Apr 2025 23:18:56 +0000
Message-ID: <402934.patch.d0732fabc171@nixpkgs.nixlore.dev>
In-Reply-To: <402934@nixpkgs.nixlore.dev>
References: <402934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402934/commits/d0732fabc171a912998606e2c900a58165078525
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nickstenning/honcho/compare/v1.1.0...v2.0.0
---
 pkgs/by-name/ho/honcho/package.nix | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ho/honcho/package.nix b/pkgs/by-name/ho/honcho/package.nix
index d60201187883..4e6ec490dd5b 100644
--- a/pkgs/by-name/ho/honcho/package.nix
+++ b/pkgs/by-name/ho/honcho/package.nix
@@ -4,22 +4,22 @@
   python3Packages,
 }:
 
-let
-  pname = "honcho";
-in
-
 python3Packages.buildPythonApplication rec {
-  name = "${pname}-${version}";
-  version = "1.1.0";
+  pname = "honcho";
+  version = "2.0.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nickstenning";
     repo = "honcho";
-    rev = "v${version}";
-    sha256 = "1y0r8dw4pqcq7r4n58ixjdg1iy60lp0gxsd7d2jmhals16ij71rj";
+    tag = "v${version}";
+    hash = "sha256-hXPoqxK9jzCn7KrQ6zH0E/3YVC60OSoiUx6654+bhhw=";
   };
 
-  propagatedBuildInputs = [ python3Packages.setuptools ];
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
 
   nativeCheckInputs = with python3Packages; [
     jinja2
@@ -33,16 +33,18 @@ python3Packages.buildPythonApplication rec {
 
   checkPhase = ''
     runHook preCheck
+
     PATH=$out/bin:$PATH coverage run -m pytest
+
     runHook postCheck
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Python clone of Foreman, a tool for managing Procfile-based applications";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     homepage = "https://github.com/nickstenning/honcho";
-    maintainers = with maintainers; [ benley ];
-    platforms = platforms.unix;
+    maintainers = with lib.maintainers; [ benley ];
+    platforms = lib.platforms.unix;
     mainProgram = "honcho";
   };
 }
