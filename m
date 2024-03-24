From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] testers.lycheeLinkCheck: Fix plain derivation remap, showcase emptyDirectory
Date: Sun, 24 Mar 2024 15:50:09 +0000
Message-ID: <298665.patch.60536f85a3b9@nixpkgs.nixlore.dev>
In-Reply-To: <298665@nixpkgs.nixlore.dev>
References: <298665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298665/commits/60536f85a3b967b0ee866b2fe5264d1faa774030
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/testers.chapter.md          |  9 +++++-
 pkgs/build-support/testers/lychee.nix         |  8 +++---
 pkgs/tools/networking/lychee/default.nix      |  1 +
 .../lychee/tests/fail-emptyDirectory.nix      | 28 +++++++++++++++++++
 4 files changed, 41 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/tools/networking/lychee/tests/fail-emptyDirectory.nix

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index a4ebe4187eb8..4bbf674e4001 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -89,7 +89,14 @@ It has two modes:
 
   Before checking the existence of a URL, the regular expressions are matched and replaced by their corresponding values.
 
-  Example: `{ "https://blog\\.example\\.com" = site; }`
+  Example:
+
+  ```nix
+  {
+    "https://nix\\.dev/manual/nix/[a-z0-9.-]*" = "${nix.doc}/share/doc/nix/manual";
+    "https://nixos\\.org/manual/nix/(un)?stable" = "${emptyDirectory}/placeholder-to-disallow-old-nix-docs-urls";
+  }
+  ```
 
   Store path in the attribute values are automatically prefixed with `file://`, because lychee requires this for paths in the file system.
   If this is a problem, or if you need to control the order in which replacements are performed, use `extraConfig.remap` instead.
diff --git a/pkgs/build-support/testers/lychee.nix b/pkgs/build-support/testers/lychee.nix
index 89925c920147..b8ce3e1014a7 100644
--- a/pkgs/build-support/testers/lychee.nix
+++ b/pkgs/build-support/testers/lychee.nix
@@ -4,11 +4,11 @@ let
   inherit (lib.strings) hasPrefix;
 
   toURL = v:
-    if builtins.isString v && hasPrefix builtins.storeDir v
-      || isPath v
+    let s = "${v}";
+    in if hasPrefix builtins.storeDir s
     then # lychee requires that paths on the file system are prefixed with file://
-      "file://${v}"
-    else "${v}";
+      "file://${s}"
+    else s;
 
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-lycheeLinkCheck
   # or doc/builders/testers.chapter.md
diff --git a/pkgs/tools/networking/lychee/default.nix b/pkgs/tools/networking/lychee/default.nix
index ce1c3cfb406f..d81ec321200e 100644
--- a/pkgs/tools/networking/lychee/default.nix
+++ b/pkgs/tools/networking/lychee/default.nix
@@ -48,6 +48,7 @@ rustPlatform.buildRustPackage rec {
     #       Which is true most of the time, but not necessarily after overriding.
     ok = callPackage ./tests/ok.nix { };
     fail = callPackage ./tests/fail.nix { };
+    fail-emptyDirectory = callPackage ./tests/fail-emptyDirectory.nix { };
     network = testers.runNixOSTest ./tests/network.nix;
   };
 
diff --git a/pkgs/tools/networking/lychee/tests/fail-emptyDirectory.nix b/pkgs/tools/networking/lychee/tests/fail-emptyDirectory.nix
new file mode 100644
index 000000000000..9db4b23b1bc9
--- /dev/null
+++ b/pkgs/tools/networking/lychee/tests/fail-emptyDirectory.nix
@@ -0,0 +1,28 @@
+{ runCommand, testers, emptyDirectory }:
+let
+  sitePkg = runCommand "site" { } ''
+    dist=$out/dist
+    mkdir -p $dist
+    echo "<html><body><a href=\"https://example.com/foo\">foo</a></body></html>" > $dist/index.html
+    echo "<html><body></body></html>" > $dist/foo.html
+  '';
+  check = testers.lycheeLinkCheck {
+    site = sitePkg + "/dist";
+    remap = {
+      # Normally would recommend to append a subpath that hints why it's forbidden; see example in docs.
+      # However, we also want to test that a package is converted to a string *before*
+      # it's tested whether it's a store path. Mistake made during development caused:
+      # cannot check URI: InvalidUrlRemap("The remapping pattern must produce a valid URL, but it is not: /nix/store/4d0ix...empty-directory/foo
+      "https://example.com" = emptyDirectory;
+    };
+  };
+
+  failure = testers.testBuildFailure check;
+in
+  runCommand "link-check-fail" { inherit failure; } ''
+    # The details of the message might change, but we have to make sure the
+    # correct error is reported, so that we know it's not something else that
+    # went wrong.
+    grep 'empty-directory/foo.*Cannot find file' $failure/testBuildFailure.log >/dev/null
+    touch $out
+  ''
