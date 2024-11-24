From: "Dilip" <igoldlip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textblob: disable tests
Date: Sun, 24 Nov 2024 11:56:56 +0000
Message-ID: <358687.patch.008599f12542@nixpkgs.nixlore.dev>
In-Reply-To: <358687@nixpkgs.nixlore.dev>
References: <358687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358687/commits/008599f125422ca4f76818b60d3248bedcd24075
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textblob/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/textblob/default.nix b/pkgs/development/python-modules/textblob/default.nix
index 08f42f0f1cec..5c7f8b4ff90e 100644
--- a/pkgs/development/python-modules/textblob/default.nix
+++ b/pkgs/development/python-modules/textblob/default.nix
@@ -21,7 +21,9 @@ buildPythonPackage rec {
 
   dependencies = [ nltk ];
 
-  doCheck = true;
+  # Test process requires pytestCheckHook and network access to download wordnet
+  # Error: 'wordnet not found' 'Attempted to load corpora/wordnet'
+  doCheck = false;
 
   pythonImportsCheck = [ "textblob" ];
 
