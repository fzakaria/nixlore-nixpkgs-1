From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dbf: Fix not running hooks in checkPhase
Date: Sun, 13 Oct 2024 07:36:20 +0000
Message-ID: <348204.patch.c78221a3eb85@nixpkgs.nixlore.dev>
In-Reply-To: <348204@nixpkgs.nixlore.dev>
References: <348204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348204/commits/c78221a3eb850c564be1d44cdc9c05bc097ee87e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 923d79c8e239033b6cd78a344e46e577e2cb00bf)
---
 pkgs/development/python-modules/dbf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dbf/default.nix b/pkgs/development/python-modules/dbf/default.nix
index ebe64fa28a50..10c448335b8f 100644
--- a/pkgs/development/python-modules/dbf/default.nix
+++ b/pkgs/development/python-modules/dbf/default.nix
@@ -22,7 +22,9 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ aenum ];
 
   checkPhase = ''
+    runHook preCheck
     ${python.interpreter} -m dbf.test
+    runHook postCheck
   '';
 
   pythonImportsCheck = [ "dbf" ];
