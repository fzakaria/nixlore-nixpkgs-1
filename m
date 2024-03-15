From: "Florian RICHER" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] Add unit test with package structure
Date: Fri, 15 Mar 2024 19:26:54 +0000
Message-ID: <296237.patch.b77ff3445a89@nixpkgs.nixlore.dev>
In-Reply-To: <296237@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237/commits/b77ff3445a89da0897b27c5e1e94d49ec58ab978
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 488531890217..d249ddb04178 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -297,6 +297,20 @@ runTests {
     expected = "a\nb\nc\n";
   };
 
+  testMakeIncludePathWithPkgs = {
+    expr = (makeIncludePath [
+      { dev = "/nix/store/bash"; }
+      # lib.getOutput "dev" return out if "dev" is not found
+      { out = "/nix/store/openssl"; }
+    ]);
+    expected = "/nix/store/bash/include:/nix/store/openssl/include";
+  };
+
+  testMakeIncludePathWithEmptyList = {
+    expr = (makeIncludePath [ ]);
+    expected = "";
+  };
+
   testMakeIncludePathWithOneString = {
     expr = (makeIncludePath [ "/usr" ]);
     expected = "/usr/include";
