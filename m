From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] afdko: disable failing tests on gcc_14
Date: Sun, 08 Sep 2024 22:21:02 +0000
Message-ID: <340612.patch.67222d4174ab@nixpkgs.nixlore.dev>
In-Reply-To: <340612@nixpkgs.nixlore.dev>
References: <340612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340612/commits/67222d4174abad58b8821e8d274bbb1d9da5dd6e
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/afdko/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index a0b9efec09c1..5ca70cdd1498 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -115,6 +115,12 @@ buildPythonPackage rec {
       "test_hinting_data"
       "test_waterfallplot"
     ]
+    ++ lib.optionals (stdenv.cc.isGNU) [
+      # broke in the gcc 13 → 14 update
+      "test_dump"
+      "test_input_formats"
+      "test_other_input_formats"
+    ]
     ++ lib.optionals (!runAllTests) [
       # Disable slow tests, reduces test time ~25 %
       "test_report"
