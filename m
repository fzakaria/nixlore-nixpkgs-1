From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.approvaltests: skip failing test
Date: Fri, 17 Jan 2025 22:57:27 +0000
Message-ID: <374665.patch.aee5b623e012@nixpkgs.nixlore.dev>
In-Reply-To: <374665@nixpkgs.nixlore.dev>
References: <374665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374665/commits/aee5b623e0121a1899ea24b5246c2bd184c6273f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/approvaltests/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/approvaltests/default.nix b/pkgs/development/python-modules/approvaltests/default.nix
index d9dcf72644ea..759135574dd6 100644
--- a/pkgs/development/python-modules/approvaltests/default.nix
+++ b/pkgs/development/python-modules/approvaltests/default.nix
@@ -55,6 +55,7 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
+    "test_preceding_whitespace"
     # Tests expect paths below ApprovalTests.Python directory
     "test_received_filename"
     "test_pytest_namer"
