From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shtab: Pick a fix for nargs="?" from upstream
Date: Sat, 28 Jun 2025 21:45:34 +0000
Message-ID: <420858.patch.599ca4f3382e@nixpkgs.nixlore.dev>
In-Reply-To: <420858@nixpkgs.nixlore.dev>
References: <420858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420858/commits/599ca4f3382eaf4a94ccb3fdad27d4c932f33a50
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shtab/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/shtab/default.nix b/pkgs/development/python-modules/shtab/default.nix
index f89577c49a5a..8958e9f4e112 100644
--- a/pkgs/development/python-modules/shtab/default.nix
+++ b/pkgs/development/python-modules/shtab/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   pytest-timeout,
   pytestCheckHook,
   pytest-cov-stub,
@@ -25,6 +26,14 @@ buildPythonPackage rec {
     hash = "sha256-8bAwLSdJCzFw5Vf9CKBrH5zOoojeXds7aIRncl+sLBI=";
   };
 
+  patches = [
+    # Fix bash error on optional nargs="?" (iterative/shtab#184)
+    (fetchpatch2 {
+      url = "https://github.com/iterative/shtab/commit/a04ddf92896f7e206c9b19d48dcc532765364c59.patch?full_index=1";
+      hash = "sha256-H4v81xQLI9Y9R5OyDPJevCLh4gIUaiJKHVEU/eWdNbA=";
+    })
+  ];
+
   nativeBuildInputs = [
     setuptools
     setuptools-scm
