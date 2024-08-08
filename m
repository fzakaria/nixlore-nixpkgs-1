From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python312Packages.pythran: bump gast to 0.6.0
Date: Thu, 08 Aug 2024 10:43:53 +0000
Message-ID: <333208.patch.d1c788840ecc@nixpkgs.nixlore.dev>
In-Reply-To: <333208@nixpkgs.nixlore.dev>
References: <333208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333208/commits/d1c788840ecc51990c249f24d63abd183666c580
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pythran/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pythran/default.nix b/pkgs/development/python-modules/pythran/default.nix
index e99283bc49ae..0fd4597b0a85 100644
--- a/pkgs/development/python-modules/pythran/default.nix
+++ b/pkgs/development/python-modules/pythran/default.nix
@@ -3,6 +3,7 @@
   python,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   isPy3k,
   substituteAll,
 
@@ -36,6 +37,11 @@ buildPythonPackage rec {
   };
 
   patches = [
+    (fetchpatch2 {
+      name = "bump-gast-to-0.6.0.patch";
+      url = "https://github.com/serge-sans-paille/pythran/commit/840a0e706ec39963aec6bcd1f118bf33177c20b4.patch";
+      hash = "sha256-FHGXWuAX/Nmn6uEfQgAXfUxIdApDwSfHHtOStxyme/0=";
+    })
     # Hardcode path to mp library
     (substituteAll {
       src = ./0001-hardcode-path-to-libgomp.patch;
