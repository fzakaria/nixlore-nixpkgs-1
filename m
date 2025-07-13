From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.compressai: disable test that fails in the sandbox on Darwin
Date: Sun, 13 Jul 2025 17:57:43 +0000
Message-ID: <424873.patch.ff649083b3b2@nixpkgs.nixlore.dev>
In-Reply-To: <424873@nixpkgs.nixlore.dev>
References: <424873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424873/commits/ff649083b3b20fd2644032d218288d1e9611c50a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on optional osascript app which isn't in nixpkgs.
---
 pkgs/development/python-modules/compressai/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/compressai/default.nix b/pkgs/development/python-modules/compressai/default.nix
index 2749d88def59..79de2d7596fd 100644
--- a/pkgs/development/python-modules/compressai/default.nix
+++ b/pkgs/development/python-modules/compressai/default.nix
@@ -98,6 +98,9 @@ buildPythonPackage rec {
     # Cause pytest to hang on Darwin after the tests are done
     "tests/test_eval_model.py"
     "tests/test_train.py"
+
+    # fails in sandbox as it tries to launch a web browser (which fails due to missing `osascript`)
+    "tests/test_plot.py::test_plot[plotly-ms-ssim-rgb]"
   ];
 
   meta = {
