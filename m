From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dbf: Fix not running hooks in checkPhase
Date: Fri, 22 Mar 2024 14:46:51 +0000
Message-ID: <298070.patch.923d79c8e239@nixpkgs.nixlore.dev>
In-Reply-To: <298070@nixpkgs.nixlore.dev>
References: <298070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298070/commits/923d79c8e239033b6cd78a344e46e577e2cb00bf
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
