From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sphinx: disable racy test
Date: Sat, 02 Nov 2024 18:04:18 +0000
Message-ID: <353185.patch.7e7dce448e68@nixpkgs.nixlore.dev>
In-Reply-To: <353185@nixpkgs.nixlore.dev>
References: <353185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353185/commits/7e7dce448e687f84aa1628ecc812adb919aaa072
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one fails when tests are run with too many cores.

Closes: #353176
---
 pkgs/development/python-modules/sphinx/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index dc79c8b664e5..f39899a2c5b6 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -115,6 +115,9 @@ buildPythonPackage rec {
       "test_class_alias_having_doccomment"
       "test_class_alias_for_imported_object_having_doccomment"
       "test_decorators"
+      # racy with too many threads
+      # https://github.com/NixOS/nixpkgs/issues/353176
+      "test_document_toc_only"
       # Assertion error
       "test_gettext_literalblock_additional"
       # requires cython_0, but fails miserably on 3.11
