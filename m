From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] sbomnix: move to pkgs/by-name
Date: Fri, 02 May 2025 15:57:32 +0000
Message-ID: <403659.patch.430fd9dca0bd@nixpkgs.nixlore.dev>
In-Reply-To: <403659@nixpkgs.nixlore.dev>
References: <403659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403659/commits/430fd9dca0bdf3780c2cd94185e7d69379ae2808
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbomnix/package.nix     | 100 ++++++++++++++++++++++++
 pkgs/tools/security/sbomnix/default.nix | 100 ------------------------
 pkgs/top-level/all-packages.nix         |   2 -
 3 files changed, 100 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/by-name/sb/sbomnix/package.nix
 delete mode 100644 pkgs/tools/security/sbomnix/default.nix

diff --git a/pkgs/by-name/sb/sbomnix/package.nix b/pkgs/by-name/sb/sbomnix/package.nix
new file mode 100644
index 000000000000..67ae168f0814
--- /dev/null
+++ b/pkgs/by-name/sb/sbomnix/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  fetchFromGitHub,
+  git,
+  grype,
+  nix,
+  nix-visualize,
+  python3,
+  vulnix,
+}:
+
+let
+  python = python3.override {
+    self = python3;
+    packageOverrides = self: super: {
+      pyrate-limiter = super.pyrate-limiter.overridePythonAttrs (oldAttrs: rec {
+        version = "2.10.0";
+        src = fetchFromGitHub {
+          inherit (oldAttrs.src) owner repo;
+          tag = "v${version}";
+          hash = "sha256-CPusPeyTS+QyWiMHsU0ii9ZxPuizsqv0wQy3uicrDw0=";
+        };
+        doCheck = false;
+      });
+    };
+  };
+
+in
+
+python.pkgs.buildPythonApplication rec {
+  pname = "sbomnix";
+  version = "1.7.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tiiuae";
+    repo = "sbomnix";
+    tag = "v${version}";
+    hash = "sha256-Vtrxpb6nTTR5a9sFi1NrhEflhPOwv1gt6i7DnggJwMs=";
+
+    # Remove documentation as it contains references to nix store
+    postFetch = ''
+      rm -fr "$out"/doc
+      find "$out" -name '*.md' ! -name "README.md" -exec rm -f '{}' \;
+    '';
+  };
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        git
+        nix
+        python.pkgs.graphviz
+        nix-visualize
+        vulnix
+        grype
+      ]
+    }"
+  ];
+
+  build-system = [ python.pkgs.setuptools ];
+
+  dependencies = with python.pkgs; [
+    beautifulsoup4
+    colorlog
+    dfdiskcache
+    graphviz
+    filelock
+    numpy
+    packageurl-python
+    packaging
+    pandas
+    pyrate-limiter
+    requests
+    requests-cache
+    requests-ratelimiter
+    reuse
+    tabulate
+  ];
+
+  pythonImportsCheck = [ "sbomnix" ];
+
+  # Tests require network access
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Utilities to help with software supply chain challenges on nix targets";
+    homepage = "https://github.com/tiiuae/sbomnix";
+    license = with licenses; [
+      asl20
+      bsd3
+      cc-by-30
+    ];
+    maintainers = with maintainers; [
+      henrirosten
+      jk
+    ];
+    mainProgram = "sbomnix";
+  };
+}
diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
deleted file mode 100644
index 67ae168f0814..000000000000
--- a/pkgs/tools/security/sbomnix/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  git,
-  grype,
-  nix,
-  nix-visualize,
-  python3,
-  vulnix,
-}:
-
-let
-  python = python3.override {
-    self = python3;
-    packageOverrides = self: super: {
-      pyrate-limiter = super.pyrate-limiter.overridePythonAttrs (oldAttrs: rec {
-        version = "2.10.0";
-        src = fetchFromGitHub {
-          inherit (oldAttrs.src) owner repo;
-          tag = "v${version}";
-          hash = "sha256-CPusPeyTS+QyWiMHsU0ii9ZxPuizsqv0wQy3uicrDw0=";
-        };
-        doCheck = false;
-      });
-    };
-  };
-
-in
-
-python.pkgs.buildPythonApplication rec {
-  pname = "sbomnix";
-  version = "1.7.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tiiuae";
-    repo = "sbomnix";
-    tag = "v${version}";
-    hash = "sha256-Vtrxpb6nTTR5a9sFi1NrhEflhPOwv1gt6i7DnggJwMs=";
-
-    # Remove documentation as it contains references to nix store
-    postFetch = ''
-      rm -fr "$out"/doc
-      find "$out" -name '*.md' ! -name "README.md" -exec rm -f '{}' \;
-    '';
-  };
-
-  makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        git
-        nix
-        python.pkgs.graphviz
-        nix-visualize
-        vulnix
-        grype
-      ]
-    }"
-  ];
-
-  build-system = [ python.pkgs.setuptools ];
-
-  dependencies = with python.pkgs; [
-    beautifulsoup4
-    colorlog
-    dfdiskcache
-    graphviz
-    filelock
-    numpy
-    packageurl-python
-    packaging
-    pandas
-    pyrate-limiter
-    requests
-    requests-cache
-    requests-ratelimiter
-    reuse
-    tabulate
-  ];
-
-  pythonImportsCheck = [ "sbomnix" ];
-
-  # Tests require network access
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Utilities to help with software supply chain challenges on nix targets";
-    homepage = "https://github.com/tiiuae/sbomnix";
-    license = with licenses; [
-      asl20
-      bsd3
-      cc-by-30
-    ];
-    maintainers = with maintainers; [
-      henrirosten
-      jk
-    ];
-    mainProgram = "sbomnix";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21b25bd6c3a4..6a52d254792e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7647,8 +7647,6 @@ with pkgs;
     buildDocs = false;
   };
 
-  sbomnix = callPackage ../tools/security/sbomnix { };
-
   seer = libsForQt5.callPackage ../development/tools/misc/seer { };
 
   semantik = libsForQt5.callPackage ../applications/office/semantik { };
