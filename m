From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] poetryPlugins.poetry-audit-plugin: unpin poetry
Date: Sun, 05 Jan 2025 14:11:55 +0000
Message-ID: <371138.patch.da16b33bc91e@nixpkgs.nixlore.dev>
In-Reply-To: <371138@nixpkgs.nixlore.dev>
References: <371138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371138/commits/da16b33bc91e5f6766df936326ad56d34162ea70
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poetry/plugins/poetry-audit-plugin.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/poetry/plugins/poetry-audit-plugin.nix b/pkgs/by-name/po/poetry/plugins/poetry-audit-plugin.nix
index ec9289738349..fd9c56acfea7 100644
--- a/pkgs/by-name/po/poetry/plugins/poetry-audit-plugin.nix
+++ b/pkgs/by-name/po/poetry/plugins/poetry-audit-plugin.nix
@@ -23,15 +23,19 @@ buildPythonPackage rec {
     hash = "sha256-kiNtzEup2ygCTk0zk8YV2jxAj6ZzOhP8v0U4FbV15hI=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
   ];
 
+  pythonRelaxDeps = [
+    "poetry"
+  ];
+
   buildInputs = [
     poetry
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     safety
   ];
 
