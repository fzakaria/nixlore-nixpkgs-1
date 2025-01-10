From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.freetype-py: 2.1.0.post1 -> 2.3.0
Date: Fri, 10 Jan 2025 13:49:31 +0000
Message-ID: <372656.patch.0939e71a7f8e@nixpkgs.nixlore.dev>
In-Reply-To: <372656@nixpkgs.nixlore.dev>
References: <372656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372656/commits/0939e71a7f8e7e7a68b7b9f9d71f45079275f40d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

freetype-py 2.4.0 breaks fontbakery
---
 .../python-modules/freetype-py/default.nix           | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/freetype-py/default.nix b/pkgs/development/python-modules/freetype-py/default.nix
index 5ec8f6c1b0ff..d8722ae7f0e8 100644
--- a/pkgs/development/python-modules/freetype-py/default.nix
+++ b/pkgs/development/python-modules/freetype-py/default.nix
@@ -11,12 +11,13 @@
 
 buildPythonPackage rec {
   pname = "freetype-py";
-  version = "2.1.0.post1";
+  version = "2.3.0";
   format = "setuptools";
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "1k62fx53qrv9nb73mpqi2r11wzbx41qfv5qppvh6rylywnrknf3n";
+    inherit  pname version;
+    hash = "sha256-+bZM4ycqXDWNzugkgAoy1wmX+4cqCWWlV63KIPznpdA=";
+    extension = "zip";
   };
 
   patches = [
@@ -26,6 +27,11 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "certifi", "cmake"' ""
+  '';
+
   nativeBuildInputs = [ setuptools-scm ];
 
   propagatedBuildInputs = [ freetype ];
