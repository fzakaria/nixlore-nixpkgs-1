From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ansible-later: relax yamllint
Date: Sun, 23 Mar 2025 20:23:56 +0000
Message-ID: <392503.patch.80285029e835@nixpkgs.nixlore.dev>
In-Reply-To: <392503@nixpkgs.nixlore.dev>
References: <392503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392503/commits/80285029e835199624d50e306c85ef12246a69fb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/later.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/ansible/later.nix b/pkgs/tools/admin/ansible/later.nix
index 2c626708b9b9..08012dacdccd 100644
--- a/pkgs/tools/admin/ansible/later.nix
+++ b/pkgs/tools/admin/ansible/later.nix
@@ -17,7 +17,10 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-4ZHCnLeG5gr0UtKQLU+6xnTxUbxnLcmDd51Psnaa42I=";
   };
 
-  pythonRelaxDeps = [ "python-json-logger" ];
+  pythonRelaxDeps = [
+    "python-json-logger"
+    "yamllint"
+  ];
 
   build-system = with python3Packages; [
     poetry-core
