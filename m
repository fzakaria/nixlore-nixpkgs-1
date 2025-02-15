From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvchecker: 2.15.1 -> 2.16
Date: Sat, 15 Feb 2025 01:28:13 +0000
Message-ID: <382186.patch.4f23e34c1bbc@nixpkgs.nixlore.dev>
In-Reply-To: <382186@nixpkgs.nixlore.dev>
References: <382186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382186/commits/4f23e34c1bbcfc3a18dc05f5dd67293568dd8296
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nvchecker/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nvchecker/default.nix b/pkgs/development/python-modules/nvchecker/default.nix
index fbfcd1cd1b66..d93ae1ba406d 100644
--- a/pkgs/development/python-modules/nvchecker/default.nix
+++ b/pkgs/development/python-modules/nvchecker/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "nvchecker";
-  version = "2.15.1";
+  version = "2.16";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -30,12 +30,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "lilydjwg";
     repo = "nvchecker";
-    rev = "v${version}";
-    hash = "sha256-dK3rZCoSukCzPOFVectQiF6qplUuDBh9qyN8JL0+j20=";
+    tag = "v${version}";
+    hash = "sha256-HdL3BnjQZzKXtjhQqDst6dJH82g3BONFsGUnwzDMRDA=";
   };
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [
-    setuptools
     docutils
     installShellFiles
   ];
