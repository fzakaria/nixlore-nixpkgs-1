From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.jschon: disable flaky tests
Date: Sun, 21 Jul 2024 19:31:39 +0000
Message-ID: <328971.patch.91a68d733d1f@nixpkgs.nixlore.dev>
In-Reply-To: <328971@nixpkgs.nixlore.dev>
References: <328971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328971/commits/91a68d733d1fd94481003d6e093000c598ea3431
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should fix https://hydra.nixos.org/build/265096486
---
 pkgs/development/python-modules/jschon/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/jschon/default.nix b/pkgs/development/python-modules/jschon/default.nix
index 8a1686095fbf..82a125e4460b 100644
--- a/pkgs/development/python-modules/jschon/default.nix
+++ b/pkgs/development/python-modules/jschon/default.nix
@@ -58,6 +58,11 @@ buildPythonPackage rec {
     pytest-xdist # not used upstream, but massive speedup
   ];
 
+  disabledTests = [
+    # flaky, timing sensitive
+    "test_keyword_dependency_resolution"
+  ];
+
   disabledTestPaths = [
     "tests/test_benchmarks.py"
   ];
