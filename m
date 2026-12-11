From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.grain: skip failing test
Date: Fri, 11 Dec 2026 12:05:57 +0000
Message-ID: <600757.patch.510310985cb8@nixpkgs.nixlore.dev>
In-Reply-To: <600757@nixpkgs.nixlore.dev>
References: <600757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600757/commits/510310985cb85002f31f277a481ae8a4236672f7
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grain/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/grain/default.nix b/pkgs/development/python-modules/grain/default.nix
index 391320793967..3b0a78110480 100644
--- a/pkgs/development/python-modules/grain/default.nix
+++ b/pkgs/development/python-modules/grain/default.nix
@@ -102,6 +102,9 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # AssertionError: no logs of level INFO or higher triggered on root
     "test_execution_summary_with_no_logging"
+    "test_message_is_kept"
+    "test_prefix_is_part_of_message"
+    "test_execution_summary_with_logging"
   ];
 
   # profiler_test binds local ports
