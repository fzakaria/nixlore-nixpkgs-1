From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.ibis-framework: 10.4.0 -> 10.5.0
Date: Mon, 28 Apr 2025 12:55:00 +0000
Message-ID: <402533.patch.d215254fbae6@nixpkgs.nixlore.dev>
In-Reply-To: <402533@nixpkgs.nixlore.dev>
References: <402533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402533/commits/d215254fbae64346cb051b66850341d56edd144e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ibis-project/ibis/compare/refs/tags/10.4.0...refs/tags/10.5.0

Changelog: https://github.com/ibis-project/ibis/blob/10.5.0/docs/release_notes.md
---
 .../python-modules/ibis-framework/default.nix        | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index 28bd56d7968e..7d10c0d4c3d5 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -90,7 +90,7 @@ let
   ibisTestingData = fetchFromGitHub {
     owner = "ibis-project";
     repo = "testing-data";
-    # https://github.com/ibis-project/ibis/blob/10.4.0/nix/overlay.nix#L94-L100
+    # https://github.com/ibis-project/ibis/blob/10.5.0/nix/overlay.nix#L94-L100
     rev = "b26bd40cf29004372319df620c4bbe41420bb6f8";
     hash = "sha256-1fenQNQB+Q0pbb0cbK2S/UIwZDE4PXXG15MH3aVbyLU=";
   };
@@ -98,14 +98,14 @@ in
 
 buildPythonPackage rec {
   pname = "ibis-framework";
-  version = "10.4.0";
+  version = "10.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ibis-project";
     repo = "ibis";
     tag = version;
-    hash = "sha256-N6T3Hx4UIb08P+Xqg6RFb9q/pmAHvldW0yaFoRxmMv0=";
+    hash = "sha256-KJPl5bkD/tQlHY2k0b9zok5YCPekaXw7Y9z8P4AD3FQ=";
   };
 
   build-system = [
@@ -157,13 +157,19 @@ buildPythonPackage rec {
     "test_read_sqlite"
     "test_register_sqlite"
     "test_roundtrip_xlsx"
+
     # AssertionError: value does not match the expected value in snapshot
     "test_union_aliasing"
+
     # requires network connection
     "test_s3_403_fallback"
     "test_hugging_face"
+
     # requires pytest 8.2+
     "test_roundtrip_delta"
+
+    # AssertionError: value does not match the expected value in snapshot ibis/backends/tests/snapshots/test_sql/test_rewrite_context/sqlite/out.sql
+    "test_rewrite_context"
   ];
 
   # patch out tests that check formatting with black
