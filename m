From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Add Unicode test
Date: Sat, 10 Aug 2024 18:17:49 +0000
Message-ID: <333744.patch.4e820277418f@nixpkgs.nixlore.dev>
In-Reply-To: <333744@nixpkgs.nixlore.dev>
References: <333744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333744/commits/4e820277418f0b69dbbc839d3fdda222cd08d577
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 0375235e254a..cd365940d174 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -480,6 +480,11 @@ runTests {
     expected = "one 'two three' 'four'\\''five'";
   };
 
+  testEscapeShellArgsUnicode = {
+    expr = strings.escapeShellArg "á";
+    expected = "'á'";
+  };
+
   testSplitStringsDerivation = {
     expr = take 3  (strings.splitString "/" (derivation {
       name = "name";
