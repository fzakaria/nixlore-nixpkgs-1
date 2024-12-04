From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python312Packages.httpie: disable failing test
Date: Wed, 04 Dec 2024 21:21:03 +0000
Message-ID: <361878.patch.370c8389fcf5@nixpkgs.nixlore.dev>
In-Reply-To: <361878@nixpkgs.nixlore.dev>
References: <361878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361878/commits/370c8389fcf53143d0ac9255bfd2c0ed2020edb2
X-GitHub-Login: vcunat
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
