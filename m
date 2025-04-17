From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] {nixpkgs-manual, nixos-manual}: add new test `check-nix-code-blocks`
Date: Thu, 17 Apr 2025 18:47:34 +0000
Message-ID: <399540.patch.9d069c8052f0@nixpkgs.nixlore.dev>
In-Reply-To: <399540@nixpkgs.nixlore.dev>
References: <399540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399540/commits/9d069c8052f0356fedfc4aa71b3a0cf45ec93ebb
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/package.nix         | 15 +++++++++++---
 doc/tests/check-nix-code-blocks.nix | 32 +++++++++++++++++++++++++++++
 doc/tests/mdcr-config.toml          |  3 +++
 3 files changed, 47 insertions(+), 3 deletions(-)
 create mode 100644 doc/tests/check-nix-code-blocks.nix
 create mode 100644 doc/tests/mdcr-config.toml

diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index 80733eb8dd8f..c8f469916ef4 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -10,6 +10,7 @@
   documentation-highlighter,
   nixos-render-docs,
   nixpkgs ? { },
+  markdown-code-runner,
 }:
 
 stdenvNoCC.mkDerivation (
@@ -110,9 +111,17 @@ stdenvNoCC.mkDerivation (
             open = "/share/doc/nixpkgs/manual.html";
           };
         in
-        mkShellNoCC { packages = [ devmode' ]; };
-
-      tests.manpage-urls = callPackage ../tests/manpage-urls.nix { };
+        mkShellNoCC {
+          packages = [
+            devmode'
+            markdown-code-runner
+          ];
+        };
+
+      tests = {
+        manpage-urls = callPackage ../tests/manpage-urls.nix { };
+        check-nix-code-blocks = callPackage ../tests/check-nix-code-blocks.nix { };
+      };
     };
   }
 )
diff --git a/doc/tests/check-nix-code-blocks.nix b/doc/tests/check-nix-code-blocks.nix
new file mode 100644
index 000000000000..5ec934f6bba8
--- /dev/null
+++ b/doc/tests/check-nix-code-blocks.nix
@@ -0,0 +1,32 @@
+{
+  runCommand,
+  markdown-code-runner,
+  nixfmt-rfc-style,
+}:
+
+runCommand "manual_check-nix-code-blocks"
+  {
+    nativeBuildInputs = [
+      markdown-code-runner
+      nixfmt-rfc-style
+    ];
+  }
+  ''
+    set +e
+
+    mdcr --check --config ${./mdcr-config.toml} ${./..}
+
+    if [ $? -ne 0 ]; then
+      cat <<EOF
+    Error: `mdcr` command failed. Please make sure the Nix code snippets in Markdown files are correctly formatted.
+
+    Run this command from the Nixpkgs repository root for automatic formatting:
+
+        mdcr --log debug --config ${toString ./..}/tests/mdcr-config.toml ${toString ./..}
+
+    EOF
+      exit 1
+    fi
+
+    touch "$out"
+  ''
diff --git a/doc/tests/mdcr-config.toml b/doc/tests/mdcr-config.toml
new file mode 100644
index 000000000000..489049f648f0
--- /dev/null
+++ b/doc/tests/mdcr-config.toml
@@ -0,0 +1,3 @@
+[presets.nixfmt]
+language = "nix"
+command = ["nixfmt"]
