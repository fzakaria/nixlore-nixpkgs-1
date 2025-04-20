From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixpkgs-manual: enable Markdown formatting with Prettier
Date: Sun, 20 Apr 2025 18:26:15 +0000
Message-ID: <400369.patch.6388c5f34e95@nixpkgs.nixlore.dev>
In-Reply-To: <400369@nixpkgs.nixlore.dev>
References: <400369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400369/commits/6388c5f34e956eac0d986c7582d2e260ba52d4e4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/.prettierignore            |  1 +
 doc/doc-support/package.nix    |  3 +++
 doc/tests/check-formatting.nix | 35 ++++++++++++++++++++++++++++++++++
 3 files changed, 39 insertions(+)
 create mode 100644 doc/.prettierignore
 create mode 100644 doc/tests/check-formatting.nix

diff --git a/doc/.prettierignore b/doc/.prettierignore
new file mode 100644
index 000000000000..5ce669dfb413
--- /dev/null
+++ b/doc/.prettierignore
@@ -0,0 +1 @@
+anchor.min.js
diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index db8066c8dc56..d5f98b0bdd56 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -14,6 +14,7 @@
   nixpkgs ? { },
   markdown-code-runner,
   roboto,
+  nodePackages,
 }:
 
 stdenvNoCC.mkDerivation (
@@ -132,12 +133,14 @@ stdenvNoCC.mkDerivation (
             devmode'
             nixos-render-docs-redirects'
             markdown-code-runner
+            nodePackages.prettier
           ];
         };
 
       tests = {
         manpage-urls = callPackage ../tests/manpage-urls.nix { };
         check-nix-code-blocks = callPackage ../tests/check-nix-code-blocks.nix { };
+        check-formatting = callPackage ../tests/check-formatting.nix { };
       };
     };
   }
diff --git a/doc/tests/check-formatting.nix b/doc/tests/check-formatting.nix
new file mode 100644
index 000000000000..a339a3cfece7
--- /dev/null
+++ b/doc/tests/check-formatting.nix
@@ -0,0 +1,35 @@
+{
+  runCommand,
+  nodePackages,
+  nixfmt-rfc-style,
+}:
+
+runCommand "manual_check-formatting"
+  {
+    nativeBuildInputs = [
+      nodePackages.prettier
+      nixfmt-rfc-style
+    ];
+  }
+  ''
+    set +e
+
+    pushd ${./..}
+
+    prettier --check .
+
+    if [ $? -ne 0 ]; then
+      cat <<EOF
+    Error: `prettier` command failed. Please make sure the documentation is correctly formatted.
+
+    Run these commands from the Nixpkgs repository root for automatic formatting:
+
+        cd doc/
+        prettier --write .
+
+    EOF
+      exit 1
+    fi
+
+    touch "$out"
+  ''
