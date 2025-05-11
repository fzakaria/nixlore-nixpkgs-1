From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixpkgs-manual: enable Markdown formatting with Prettier
Date: Sun, 11 May 2025 19:48:43 +0000
Message-ID: <406256.patch.b1261b944088@nixpkgs.nixlore.dev>
In-Reply-To: <406256@nixpkgs.nixlore.dev>
References: <406256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406256/commits/b1261b9440889d918d9b055fefd72fa2d42af328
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
index 023be3a3a116..a8c5c9a4fc23 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -15,6 +15,7 @@
   markdown-code-runner,
   roboto,
   treefmt,
+  nodePackages,
 }:
 stdenvNoCC.mkDerivation (
   finalAttrs:
@@ -134,12 +135,14 @@ stdenvNoCC.mkDerivation (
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
