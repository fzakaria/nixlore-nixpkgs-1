From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.httpie: disable failing test
Date: Mon, 16 Dec 2024 20:44:13 +0000
Message-ID: <365692.patch.370c8389fcf5@nixpkgs.nixlore.dev>
In-Reply-To: <365692@nixpkgs.nixlore.dev>
References: <365692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365692/commits/370c8389fcf53143d0ac9255bfd2c0ed2020edb2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpie/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/httpie/default.nix b/pkgs/development/python-modules/httpie/default.nix
index c5d776302319..3f6acefbe5b7 100644
--- a/pkgs/development/python-modules/httpie/default.nix
+++ b/pkgs/development/python-modules/httpie/default.nix
@@ -94,6 +94,8 @@ buildPythonPackage rec {
 
   disabledTests =
     [
+      # argparse output changed
+      "test_naked_invocation"
       # Test is flaky
       "test_stdin_read_warning"
       # httpbin compatibility issues
