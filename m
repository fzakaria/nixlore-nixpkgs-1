From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cjkwrap: refactor
Date: Mon, 30 Dec 2024 16:59:30 +0000
Message-ID: <369452.patch.a2061cd37ae9@nixpkgs.nixlore.dev>
In-Reply-To: <369452@nixpkgs.nixlore.dev>
References: <369452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369452/commits/a2061cd37ae9bb769738e12fadbe093619eed04b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cjkwrap/default.nix        | 25 +++++++++++++------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/cjkwrap/default.nix b/pkgs/development/python-modules/cjkwrap/default.nix
index 00854c3c0d69..bf93185a122e 100644
--- a/pkgs/development/python-modules/cjkwrap/default.nix
+++ b/pkgs/development/python-modules/cjkwrap/default.nix
@@ -1,24 +1,33 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitLab,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "cjkwrap";
   version = "2.2";
-  src = fetchPypi {
-    pname = "CJKwrap";
-    inherit version;
-    sha256 = "1b603sg6c2gv9vmlxwr6r1qvhadqk3qp6vifmijris504zjx5ix2";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "fgallaire";
+    repo = "cjkwrap";
+    rev = "v${version}";
+    hash = "sha256-0wTx3rnlUfQEE2/Z8Y7iwlsHk+CIy6ut+QIpC5yg4aM=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "cjkwrap" ];
 
-  meta = with lib; {
+  # no tests
+  doCheck = false;
+
+  meta = {
     description = "Library for wrapping and filling CJK text";
     homepage = "https://f.gallai.re/cjkwrap";
-    license = licenses.lgpl3Plus;
-    maintainers = [ maintainers.kaction ];
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.kaction ];
   };
 }
