From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Fix support for the empty shell argument
Date: Sat, 10 Aug 2024 18:17:51 +0000
Message-ID: <333744.patch.f9f41ceaeaef@nixpkgs.nixlore.dev>
In-Reply-To: <333744@nixpkgs.nixlore.dev>
References: <333744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333744/commits/f9f41ceaeaeff6b9507661b7bd7cac3a72de7f7d
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… as caught by @infinisil
---
 lib/strings.nix    | 2 +-
 lib/tests/misc.nix | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index bb792a26666f..54a5b9c67434 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1056,7 +1056,7 @@ rec {
     let
       string = toString arg;
     in
-      if match "[[:alnum:],._+:@%/-]*" string == null
+      if match "[[:alnum:],._+:@%/-]+" string == null
       then "'${replaceStrings ["'"] ["'\\''"] string}'"
       else string;
 
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index cd365940d174..7445c634558c 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -475,6 +475,11 @@ runTests {
     expected = "'esc'\\''ape\nme'";
   };
 
+  testEscapeShellArgEmpty = {
+    expr = strings.escapeShellArg "";
+    expected = "''";
+  };
+
   testEscapeShellArgs = {
     expr = strings.escapeShellArgs ["one" "two three" "four'five"];
     expected = "one 'two three' 'four'\\''five'";
