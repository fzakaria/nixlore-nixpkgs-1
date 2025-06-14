From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.langchain-mistralai: fix update script
Date: Sat, 14 Jun 2025 18:37:43 +0000
Message-ID: <416755.patch.c9e3379a7e22@nixpkgs.nixlore.dev>
In-Reply-To: <416755@nixpkgs.nixlore.dev>
References: <416755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416755/commits/c9e3379a7e224ea62bbf153d4b9ef31cc107cbfa
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-mistralai/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langchain-mistralai/default.nix b/pkgs/development/python-modules/langchain-mistralai/default.nix
index 3bd64f3fa7d8..6cc5a0baeec6 100644
--- a/pkgs/development/python-modules/langchain-mistralai/default.nix
+++ b/pkgs/development/python-modules/langchain-mistralai/default.nix
@@ -63,7 +63,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "langchain_mistralai" ];
 
   passthru.updateScript = gitUpdater {
-    pname = "langchain-mistralai==";
+    rev-prefix = "langchain-mistralai==";
   };
 
   meta = {
