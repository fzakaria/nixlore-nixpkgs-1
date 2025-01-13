From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib.cli.toGNUCommandLine: add wrapped test
Date: Mon, 13 Jan 2025 01:10:39 +0000
Message-ID: <373332.patch.86e73c3116b0@nixpkgs.nixlore.dev>
In-Reply-To: <373332@nixpkgs.nixlore.dev>
References: <373332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373332/commits/86e73c3116b03dc8858105563468c893873a5e8f
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index f0c4b6f2c5e1..345137d0d194 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1832,6 +1832,27 @@ runTests {
     ];
   };
 
+  testToGNUCommandLineWrapped = {
+    expr = cli.toGNUCommandLine { wrappingValueString = "\""; } {
+      data = builtins.toJSON { id = 0; };
+      X = "PUT";
+      retry = 3;
+      retry-delay = null;
+      url = [ "https://example.com/foo" "https://example.com/bar" ];
+      silent = false;
+      verbose = true;
+    };
+
+    expected = [
+      "-X" "\"PUT\""
+      "--data" "\"{\"id\":0}\""
+      "--retry" "\"3\""
+      "--url" "\"https://example.com/foo\""
+      "--url" "\"https://example.com/bar\""
+      "--verbose"
+    ];
+  };
+
   testToGNUCommandLineShell = {
     expr = cli.toGNUCommandLineShell {} {
       data = builtins.toJSON { id = 0; };
