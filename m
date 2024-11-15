From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.symspellpy: fix build
Date: Fri, 15 Nov 2024 10:39:02 +0000
Message-ID: <356141.patch.698795c44328@nixpkgs.nixlore.dev>
In-Reply-To: <356141@nixpkgs.nixlore.dev>
References: <356141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356141/commits/698795c44328860e9850502009895ecb98ebd5de
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ce7ad230b2c29fb17ab318bd1f5c5c4a95db7d1)
---
 .../python-modules/symspellpy/default.nix     | 21 +++----------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/symspellpy/default.nix b/pkgs/development/python-modules/symspellpy/default.nix
index e52fd3cc24fc..b0a9bc7b58ca 100644
--- a/pkgs/development/python-modules/symspellpy/default.nix
+++ b/pkgs/development/python-modules/symspellpy/default.nix
@@ -25,21 +25,6 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.8";
 
-  patches = [
-    # patch for fix tests
-    # https://github.com/mammothb/symspellpy/pull/151
-    (fetchpatch {
-      name = "fix-pkg-resources-deprecation-warning.patch";
-      url = "https://github.com/mammothb/symspellpy/commit/b0298f4936f28a79612f5509612210868548793f.patch";
-      hash = "sha256-mdUJMrcPv5zczIRP+8u5vicz2IE1AUN3YP0+zg3jqZg=";
-    })
-    (fetchpatch {
-      name = "fix-error-message-checking-py312.patch";
-      url = "https://github.com/mammothb/symspellpy/commit/f6f91e18316bed717036306c33d2ee82a922563a.patch";
-      hash = "sha256-a5KsESIEIzlbcEPq8sTB2+XkuT/vP81U8StZhaL0MbA=";
-    })
-  ];
-
   src = fetchFromGitHub {
     owner = "mammothb";
     repo = "symspellpy";
@@ -62,11 +47,11 @@ buildPythonPackage rec {
     "symspellpy.symspellpy"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Python port of SymSpell v6.7.1, which provides much higher speed and lower memory consumption";
     homepage = "https://github.com/mammothb/symspellpy";
     changelog = "https://github.com/mammothb/symspellpy/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ vizid ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vizid ];
   };
 }
