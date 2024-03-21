From: "Radik Islamov" <vizid1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.symspellpy: fix tests for python 3.12
Date: Thu, 21 Mar 2024 13:09:31 +0000
Message-ID: <297713.patch.bd2513afae72@nixpkgs.nixlore.dev>
In-Reply-To: <297713@nixpkgs.nixlore.dev>
References: <297713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297713/commits/bd2513afae7221193b41d1a830c3cc5acb968bd2
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/symspellpy/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/symspellpy/default.nix b/pkgs/development/python-modules/symspellpy/default.nix
index 7660214b72fd..ad3b732209ef 100644
--- a/pkgs/development/python-modules/symspellpy/default.nix
+++ b/pkgs/development/python-modules/symspellpy/default.nix
@@ -26,11 +26,17 @@ buildPythonPackage rec {
 
   patches = [
     # patch for fix tests
+    # https://github.com/mammothb/symspellpy/pull/151
     (fetchpatch {
       name = "fix-pkg-resources-deprecation-warning.patch";
-      url = "https://patch-diff.githubusercontent.com/raw/mammothb/symspellpy/pull/150.patch";
+      url = "https://github.com/mammothb/symspellpy/commit/b0298f4936f28a79612f5509612210868548793f.patch";
       hash = "sha256-mdUJMrcPv5zczIRP+8u5vicz2IE1AUN3YP0+zg3jqZg=";
     })
+    (fetchpatch {
+      name = "fix-error-message-checking-py312.patch";
+      url = "https://github.com/mammothb/symspellpy/commit/f6f91e18316bed717036306c33d2ee82a922563a.patch";
+      hash = "sha256-a5KsESIEIzlbcEPq8sTB2+XkuT/vP81U8StZhaL0MbA=";
+    })
   ];
 
   src = fetchFromGitHub {
