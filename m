From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] python3Packages.pyicumessageformat: inherit pname in fetchPypi
Date: Thu, 29 Aug 2024 16:18:21 +0000
Message-ID: <338217.patch.3d1765e0821b@nixpkgs.nixlore.dev>
In-Reply-To: <338217@nixpkgs.nixlore.dev>
References: <338217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338217/commits/3d1765e0821b93b81ab52a80fe7a24e4527f7db6
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyicumessageformat/default.nix            | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyicumessageformat/default.nix b/pkgs/development/python-modules/pyicumessageformat/default.nix
index efa0969006b8..f37cee1ad919 100644
--- a/pkgs/development/python-modules/pyicumessageformat/default.nix
+++ b/pkgs/development/python-modules/pyicumessageformat/default.nix
@@ -13,8 +13,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   src = fetchPypi {
-    pname = "pyicumessageformat";
-    inherit version;
+    inherit pname version;
     hash = "sha256-s+l8DtEMKxA/DzpwGqZSlwDqCrZuDzsj3I5K7hgfyEA=";
   };
 
@@ -25,6 +24,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Unopinionated Python3 parser for ICU MessageFormat";
     homepage = "https://github.com/SirStendec/pyicumessageformat/";
+    # Based on master, as upstream doesn't tag their releases on GitHub anymore
+    changelog = "https://github.com/SirStendec/pyicumessageformat/blob/master/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ erictapen ];
   };
