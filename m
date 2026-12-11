From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.grain: skip failing test
Date: Fri, 11 Dec 2026 12:05:57 +0000
Message-ID: <600757.patch.26c385030110@nixpkgs.nixlore.dev>
In-Reply-To: <600757@nixpkgs.nixlore.dev>
References: <600757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600757/commits/26c3850301109489a09a5f83062c525d8ed4d9c7
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grain/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/grain/default.nix b/pkgs/development/python-modules/grain/default.nix
index 391320793967..b6a4b9ca7d3e 100644
--- a/pkgs/development/python-modules/grain/default.nix
+++ b/pkgs/development/python-modules/grain/default.nix
@@ -99,9 +99,14 @@ buildPythonPackage (finalAttrs: {
     # Requires tensorflow
     "${placeholder "out"}/${python.sitePackages}/grain/_src/core/tf_import_smoke_test.py"
   ];
+  # https://github.com/google/grain/blob/v0.2.19/grain/_src/python/dataset/dataset_test.py#L1431
+  # these tests should fail when run via pytest:
+  # AssertionError: no logs of level INFO or higher triggered on root
   disabledTests = [
-    # AssertionError: no logs of level INFO or higher triggered on root
+    "test_execution_summary_with_logging"
     "test_execution_summary_with_no_logging"
+    "test_message_is_kept"
+    "test_prefix_is_part_of_message"
   ];
 
   # profiler_test binds local ports
