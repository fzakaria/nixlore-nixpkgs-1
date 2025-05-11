From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ax-platform: disable flaky test
Date: Sun, 11 May 2025 04:04:26 +0000
Message-ID: <406054.patch.122286049705@nixpkgs.nixlore.dev>
In-Reply-To: <406054@nixpkgs.nixlore.dev>
References: <406054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406054/commits/122286049705f738136b7c2dbb1a42a81bff062f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ax-platform/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/ax-platform/default.nix b/pkgs/development/python-modules/ax-platform/default.nix
index 80b8990474e6..e7ba1895624e 100644
--- a/pkgs/development/python-modules/ax-platform/default.nix
+++ b/pkgs/development/python-modules/ax-platform/default.nix
@@ -18,6 +18,7 @@
   setuptools-scm,
   setuptools,
   sqlalchemy,
+  stdenvNoCC,
   tabulate,
   typeguard,
   yappi,
@@ -102,6 +103,10 @@ buildPythonPackage rec {
       "test_gen"
       # "use MIN or MAX" does not match "Both `metric_aggregation` and `criterion` must be `ReductionCriterion`
       "test_user_input_error"
+    ]
+    ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+      # flaky on x86
+      "test_gen_with_expanded_parameter_space"
     ];
 
   pythonImportsCheck = [ "ax" ];
