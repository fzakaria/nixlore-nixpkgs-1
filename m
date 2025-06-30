From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.holoviews: fix test breakage
Date: Mon, 30 Jun 2025 19:41:04 +0000
Message-ID: <421328.patch.6f94f95fcadf@nixpkgs.nixlore.dev>
In-Reply-To: <421328@nixpkgs.nixlore.dev>
References: <421328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421328/commits/6f94f95fcadf38d871c315771ee0d66f222138f8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FutureWarning was triggering test failures. Set to ignore this.
---
 pkgs/development/python-modules/holoviews/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/holoviews/default.nix b/pkgs/development/python-modules/holoviews/default.nix
index d5ce22c73f40..6dd3950c2587 100644
--- a/pkgs/development/python-modules/holoviews/default.nix
+++ b/pkgs/development/python-modules/holoviews/default.nix
@@ -58,6 +58,11 @@ buildPythonPackage rec {
     flaky
   ];
 
+  pytestFlagsArray = [
+    "-W"
+    "ignore::FutureWarning"
+  ];
+
   disabledTests = [
     # All the below fail due to some change in flaky API
     "test_periodic_param_fn_non_blocking"
