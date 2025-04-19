From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.man: migrate to runTest
Date: Sat, 19 Apr 2025 20:22:13 +0000
Message-ID: <400169.patch.193857d5823e@nixpkgs.nixlore.dev>
In-Reply-To: <400169@nixpkgs.nixlore.dev>
References: <400169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400169/commits/193857d5823ed65199a7296a524de72d2967838a
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/man.nix       | 192 +++++++++++++++++++-------------------
 2 files changed, 96 insertions(+), 98 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0e460313dc69..27cda8ba09f2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -770,7 +770,7 @@ in
   mailhog = runTest ./mailhog.nix;
   mailpit = runTest ./mailpit.nix;
   mailman = runTest ./mailman.nix;
-  man = handleTest ./man.nix { };
+  man = runTest ./man.nix;
   mariadb-galera = handleTest ./mysql/mariadb-galera.nix { };
   marytts = handleTest ./marytts.nix { };
   mastodon = pkgs.recurseIntoAttrs (handleTest ./web-apps/mastodon { inherit handleTestOn; });
diff --git a/nixos/tests/man.nix b/nixos/tests/man.nix
index 510a46a46ec9..5155fcbe055a 100644
--- a/nixos/tests/man.nix
+++ b/nixos/tests/man.nix
@@ -1,111 +1,109 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
-  let
-    manImplementations = [
-      "mandoc"
-      "man-db"
-    ];
+{ pkgs, lib, ... }:
+let
+  manImplementations = [
+    "mandoc"
+    "man-db"
+  ];
 
-    machineNames = builtins.map machineSafe manImplementations;
+  machineNames = builtins.map machineSafe manImplementations;
 
-    makeConfig = useImpl: {
-      # Note: mandoc currently can't index symlinked section directories.
-      # So if a man section comes from one package exclusively (e. g.
-      # 1p from man-pages-posix and 2 from man-pages), it isn't searchable.
-      environment.systemPackages = [
-        pkgs.man-pages
-        pkgs.openssl
-        pkgs.libunwind
-      ];
+  makeConfig = useImpl: {
+    # Note: mandoc currently can't index symlinked section directories.
+    # So if a man section comes from one package exclusively (e. g.
+    # 1p from man-pages-posix and 2 from man-pages), it isn't searchable.
+    environment.systemPackages = [
+      pkgs.man-pages
+      pkgs.openssl
+      pkgs.libunwind
+    ];
 
-      documentation = {
-        enable = true;
-        nixos.enable = lib.mkForce true;
-        dev.enable = true;
-        man =
-          {
-            enable = true;
-            generateCaches = true;
-          }
-          // lib.listToAttrs (
-            builtins.map (impl: {
-              name = impl;
-              value = {
-                enable = useImpl == impl;
-              };
-            }) manImplementations
-          );
-      };
+    documentation = {
+      enable = true;
+      nixos.enable = lib.mkForce true;
+      dev.enable = true;
+      man =
+        {
+          enable = true;
+          generateCaches = true;
+        }
+        // lib.listToAttrs (
+          builtins.map (impl: {
+            name = impl;
+            value = {
+              enable = useImpl == impl;
+            };
+          }) manImplementations
+        );
     };
+  };
 
-    machineSafe = builtins.replaceStrings [ "-" ] [ "_" ];
-  in
-  {
-    name = "man";
-    meta.maintainers = [ lib.maintainers.sternenseemann ];
+  machineSafe = builtins.replaceStrings [ "-" ] [ "_" ];
+in
+{
+  name = "man";
+  meta.maintainers = [ lib.maintainers.sternenseemann ];
 
-    nodes = lib.listToAttrs (
-      builtins.map (i: {
-        name = machineSafe i;
-        value = makeConfig i;
-      }) manImplementations
-    );
+  nodes = lib.listToAttrs (
+    builtins.map (i: {
+      name = machineSafe i;
+      value = makeConfig i;
+    }) manImplementations
+  );
 
-    testScript =
-      ''
-        import re
-        start_all()
+  testScript =
+    ''
+      import re
+      start_all()
 
-        def match_man_k(page, section, haystack):
-          """
-          Check if the man page {page}({section}) occurs in
-          the output of `man -k` given as haystack. Note:
-          This is not super reliable, e. g. it can't deal
-          with man pages that are in multiple sections.
-          """
+      def match_man_k(page, section, haystack):
+        """
+        Check if the man page {page}({section}) occurs in
+        the output of `man -k` given as haystack. Note:
+        This is not super reliable, e. g. it can't deal
+        with man pages that are in multiple sections.
+        """
 
-          for line in haystack.split("\n"):
-            # man -k can look like this:
-            # page(3) - bla
-            # page (3) - bla
-            # pagea, pageb (3, 3P) - foo
-            # pagea, pageb, pagec(3) - bar
-            pages = line.split("(")[0]
-            sections = re.search("\\([a-zA-Z1-9, ]+\\)", line)
-            if sections is None:
-              continue
-            else:
-              sections = sections.group(0)[1:-1]
+        for line in haystack.split("\n"):
+          # man -k can look like this:
+          # page(3) - bla
+          # page (3) - bla
+          # pagea, pageb (3, 3P) - foo
+          # pagea, pageb, pagec(3) - bar
+          pages = line.split("(")[0]
+          sections = re.search("\\([a-zA-Z1-9, ]+\\)", line)
+          if sections is None:
+            continue
+          else:
+            sections = sections.group(0)[1:-1]
 
-            if page in pages and f'{section}' in sections:
-              return True
+          if page in pages and f'{section}' in sections:
+            return True
 
-          return False
+        return False
 
-      ''
-      + lib.concatMapStrings (machine: ''
-        with subtest("Test direct man page lookups in ${machine}"):
-          # man works
-          ${machine}.succeed("man man > /dev/null")
-          # devman works
-          ${machine}.succeed("man 3 libunwind > /dev/null")
-          # NixOS configuration man page is installed
-          ${machine}.succeed("man configuration.nix > /dev/null")
+    ''
+    + lib.concatMapStrings (machine: ''
+      with subtest("Test direct man page lookups in ${machine}"):
+        # man works
+        ${machine}.succeed("man man > /dev/null")
+        # devman works
+        ${machine}.succeed("man 3 libunwind > /dev/null")
+        # NixOS configuration man page is installed
+        ${machine}.succeed("man configuration.nix > /dev/null")
 
-        with subtest("Test generateCaches via man -k in ${machine}"):
-          expected = [
-            ("openssl", "ssl", 3),
-            ("unwind", "libunwind", 3),
-            ("user", "useradd", 8),
-            ("user", "userdel", 8),
-            ("mem", "free", 3),
-            ("mem", "free", 1),
-          ]
+      with subtest("Test generateCaches via man -k in ${machine}"):
+        expected = [
+          ("openssl", "ssl", 3),
+          ("unwind", "libunwind", 3),
+          ("user", "useradd", 8),
+          ("user", "userdel", 8),
+          ("mem", "free", 3),
+          ("mem", "free", 1),
+        ]
 
-          for (keyword, page, section) in expected:
-            matches = ${machine}.succeed(f"man -k {keyword}")
-            if not match_man_k(page, section, matches):
-              raise Exception(f"{page}({section}) missing in matches: {matches}")
-      '') machineNames;
-  }
-)
+        for (keyword, page, section) in expected:
+          matches = ${machine}.succeed(f"man -k {keyword}")
+          if not match_man_k(page, section, matches):
+            raise Exception(f"{page}({section}) missing in matches: {matches}")
+    '') machineNames;
+}
