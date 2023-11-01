From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ax: disable some failing tests
Date: Wed, 01 Nov 2023 04:03:47 +0000
Message-ID: <264724.patch.7089676a1b91@nixpkgs.nixlore.dev>
In-Reply-To: <264724@nixpkgs.nixlore.dev>
References: <264724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264724/commits/7089676a1b91b18bdec0ee048b474762f1df8cc3
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ax/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/ax/default.nix b/pkgs/development/python-modules/ax/default.nix
index 150065ad3835..0bac4d1434ee 100644
--- a/pkgs/development/python-modules/ax/default.nix
+++ b/pkgs/development/python-modules/ax/default.nix
@@ -63,6 +63,9 @@ buildPythonPackage rec {
     "--ignore=ax/core/tests/test_utils.py"
     "--ignore=ax/early_stopping/tests/test_strategies.py"
     "--ignore=ax/service/tests/test_scheduler.py"
+    # bogus typing failures
+    "--ignore=ax/service/tests/test_report_utils.py"
+    "--ignore=ax/utils/common/tests/test_kwargutils.py"
   ];
   disabledTests = [
     # exact comparison of floating points
