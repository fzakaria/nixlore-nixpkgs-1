From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] asciinema_2: hammer
Date: Tue, 17 Sep 2024 00:47:32 +0000
Message-ID: <342425.patch.94ac87fb1f93@nixpkgs.nixlore.dev>
In-Reply-To: <342425@nixpkgs.nixlore.dev>
References: <342425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342425/commits/94ac87fb1f9396f995a6be3c083d23881ba5830b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- get rid of rec
- strictDeps
- reorder meta
- add version test
- add AndersonTorres as maintainer
---
 pkgs/by-name/as/asciinema_2/package.nix | 76 +++++++++++++++++--------
 1 file changed, 51 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/as/asciinema_2/package.nix b/pkgs/by-name/as/asciinema_2/package.nix
index f84c93eb3faa..0f69f116d2ed 100644
--- a/pkgs/by-name/as/asciinema_2/package.nix
+++ b/pkgs/by-name/as/asciinema_2/package.nix
@@ -1,36 +1,62 @@
 {
   lib,
-  python3Packages,
   fetchFromGitHub,
+  python3Packages,
+  testers,
 }:
 
-python3Packages.buildPythonApplication rec {
-  pname = "asciinema";
-  version = "2.4.0";
-  pyproject = true;
+let
+  self = python3Packages.buildPythonApplication {
+    pname = "asciinema";
+    version = "2.4.0";
+    pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "asciinema";
-    repo = "asciinema";
-    rev = "v${version}";
-    hash = "sha256-UegLwpJ+uc9cW3ozLQJsQBjIGD7+vzzwzQFRV5gmDmI=";
-  };
+    src = fetchFromGitHub {
+      owner = "asciinema";
+      repo = "asciinema";
+      rev = "v${self.version}";
+      hash = "sha256-UegLwpJ+uc9cW3ozLQJsQBjIGD7+vzzwzQFRV5gmDmI=";
+    };
+
+    build-system = [ python3Packages.setuptools ];
+
+    nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+    postPatch = ''
+      substituteInPlace tests/pty_test.py \
+        --replace-fail "python3" "${python3Packages.python.interpreter}"
+    '';
 
-  build-system = [ python3Packages.setuptools ];
+    strictDeps = true;
 
-  postPatch = ''
-    substituteInPlace tests/pty_test.py \
-      --replace-fail "python3" "${python3Packages.python.interpreter}"
-  '';
+    passthru = {
+      tests.version = testers.testVersion {
+        package = self;
+        command = ''
+          export HOME=$TMP
+          asciinema --version
+        '';
+      };
+    };
 
-  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+    meta = {
+      homepage = "https://asciinema.org/";
+      description = "Terminal session recorder and the best companion of asciinema.org";
+      longDescription = ''
+        asciinema is a suite of tools for recording, replaying, and sharing
+        terminal sessions. It is free and open-source software (FOSS), created
+        by Marcin Kulik.
 
-  meta = {
-    description = "Terminal session recorder and the best companion of asciinema.org";
-    homepage = "https://asciinema.org/";
-    license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.all;
-    mainProgram = "asciinema";
+        Its typical use cases include creating tutorials, demonstrating
+        command-line tools, and sharing reproducible bug reports. It focuses on
+        simplicity and interoperability, which makes it a popular choice among
+        computer users working with the command-line, such as developers or
+        system administrators.
+      '';
+      license = with lib.licenses; [ gpl3Plus ];
+      mainProgram = "asciinema";
+      maintainers = with lib.maintainers; [ AndersonTorres ];
+    };
   };
-}
+in
+self
