From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] duplicity: drop useless pytest-runner, run pytest explicitly trough pytestCheckHook
Date: Sun, 21 Jul 2024 14:20:18 +0000
Message-ID: <328922.patch.0d683ad8790d@nixpkgs.nixlore.dev>
In-Reply-To: <328922@nixpkgs.nixlore.dev>
References: <328922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328922/commits/0d683ad8790d8ad37275054a25e7e14ddded7144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before it was presumable run via python setup.py test which now throws
an error.
---
 pkgs/tools/backup/duplicity/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
index 71d63a622d4d..da32f2323343 100644
--- a/pkgs/tools/backup/duplicity/default.nix
+++ b/pkgs/tools/backup/duplicity/default.nix
@@ -99,8 +99,7 @@ let self = python3.pkgs.buildPythonApplication rec {
     lockfile
     mock
     pexpect
-    pytest
-    pytest-runner
+    pytestCheckHook
     fasteners
   ]);
 
