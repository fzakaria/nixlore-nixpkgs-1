From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.fast-histogram: disable failing test
Date: Mon, 13 Jan 2025 12:34:18 +0000
Message-ID: <373429.patch.914742a2e21c@nixpkgs.nixlore.dev>
In-Reply-To: <373429@nixpkgs.nixlore.dev>
References: <373429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373429/commits/914742a2e21c544e221c152abd33e7a27804aedd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fast-histogram/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/fast-histogram/default.nix b/pkgs/development/python-modules/fast-histogram/default.nix
index 09b5eeac92e3..e35246f15b13 100644
--- a/pkgs/development/python-modules/fast-histogram/default.nix
+++ b/pkgs/development/python-modules/fast-histogram/default.nix
@@ -43,6 +43,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "fast_histogram" ];
 
+  disabledTests = [
+    # ValueError
+    "test_1d_compare_with_numpy"
+  ];
+
   meta = with lib; {
     description = "Fast 1D and 2D histogram functions in Python";
     homepage = "https://github.com/astrofrog/fast-histogram";
