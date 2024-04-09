From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.sphinx: disable flaky test
Date: Tue, 09 Apr 2024 06:51:24 +0000
Message-ID: <302770.patch.168279c7cdf3@nixpkgs.nixlore.dev>
In-Reply-To: <302770@nixpkgs.nixlore.dev>
References: <302770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302770/commits/168279c7cdf325f9b81c00dd0175377f71a02d89
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 96b8d5890aec..779df69da9da 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -123,6 +123,12 @@ buildPythonPackage rec {
     "test_partialfunction"
   ];
 
+  disabledTestPaths = [
+    # flaky test under load:
+    # (           index: line    2) broken    http://localhost:7777/#top - HTTPConnectionPool(host='localhost', port=7777): Read timed out. (read timeout=0.05)
+    "tests/test_build_linkcheck.py"
+  ];
+
   meta = {
     description = "Python documentation generator";
     longDescription = ''
