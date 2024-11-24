From: "Dilip" <117019901+idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove overuse of with lib
Date: Sun, 24 Nov 2024 11:34:29 +0000
Message-ID: <358680.patch.36c432e92d7f@nixpkgs.nixlore.dev>
In-Reply-To: <358680@nixpkgs.nixlore.dev>
References: <358680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358680/commits/36c432e92d7fc10cdd0dfae5884b6d51ca14bc2a
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textblob/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/textblob/default.nix b/pkgs/development/python-modules/textblob/default.nix
index 0cf523eecea6..861c06e50d53 100644
--- a/pkgs/development/python-modules/textblob/default.nix
+++ b/pkgs/development/python-modules/textblob/default.nix
@@ -21,15 +21,15 @@ buildPythonPackage rec {
 
   dependencies = [ nltk ];
 
-  doCheck = true;
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "textblob" ];
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/sloria/TextBlob/releases/tag/${version}";
     description = "Simplified Text processing";
     homepage = "https://textblob.readthedocs.io/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ idlip ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ idlip ];
   };
 }
