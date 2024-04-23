From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] testers.testVersion: Add positive testcases
Date: Tue, 23 Apr 2024 15:13:00 +0000
Message-ID: <306307.patch.b05491ccd56f@nixpkgs.nixlore.dev>
In-Reply-To: <306307@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307/commits/b05491ccd56f8df176360e17eba24b9223fdb778
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/test/default.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
index da67711156be..26b33033685a 100644
--- a/pkgs/build-support/testers/test/default.nix
+++ b/pkgs/build-support/testers/test/default.nix
@@ -210,4 +210,23 @@ lib.recurseIntoAttrs {
         touch $out
       '';
   };
+
+  testVersion = let inherit (testers) testVersion; in {
+    # Test with default arguments
+    hello = testVersion { package = pkgs.hello; };
+
+    # Test non-default arguments
+    cat = testVersion {
+      package = pkgs.coreutils;
+      executable = "cat"; # must pet
+    };
+    ffmpeg = testVersion {
+      package = pkgs.ffmpeg;
+      parameter = "-version";
+    };
+    mlterm = testVersion {
+      package = pkgs.mlterm;
+      exitCode = 1;
+    };
+  };
 }
