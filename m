From: "Geoffrey Huntley" <geoff@sourcegraph.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] amp-cli: rename to ampcode with backward compatibility alias
Date: Fri, 04 Jul 2025 08:36:54 +0000
Message-ID: <422339.patch.0f6709ce2763@nixpkgs.nixlore.dev>
In-Reply-To: <422339@nixpkgs.nixlore.dev>
References: <422339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422339/commits/0f6709ce2763a2ebd30b04534d20f995e7058c1b
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Renamed package from amp-cli to ampcode
- Added backward compatibility alias: amp-cli = ampcode
- Shell script remains named "amp" as requested
- Maintains all existing functionality and metadata

Amp-Thread: https://ampcode.com/threads/T-72f14e4d-dc4e-4fc1-8cef-aec1772602a1
Co-authored-by: Amp <amp@ampcode.com>
---
 pkgs/by-name/am/amp-cli/package.nix | 41 ----------------------------
 pkgs/by-name/am/ampcode/package.nix | 42 +++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix          |  1 +
 3 files changed, 43 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/am/amp-cli/package.nix
 create mode 100644 pkgs/by-name/am/ampcode/package.nix

diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
deleted file mode 100644
index f441898b5824..000000000000
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  writeShellApplication,
-  nodejs_22,
-  testers,
-}:
-
-writeShellApplication {
-  name = "amp";
-  
-  runtimeInputs = [
-    nodejs_22
-  ];
-  
-  text = ''
-    exec npx --yes @sourcegraph/amp "$@"
-  '';
-  
-
-  passthru.tests.version = testers.testVersion {
-    package = (writeShellApplication {
-      name = "amp";
-      runtimeInputs = [ nodejs_22 ];
-      text = ''exec npx --yes @sourcegraph/amp "$@"'';
-    });
-    command = "HOME=$(mktemp -d) amp --version";
-  };
-  
-  meta = {
-    description = "CLI for Amp, an agentic coding agent in research preview from Sourcegraph";
-    homepage = "https://ampcode.com/";
-    downloadPage = "https://www.npmjs.com/package/@sourcegraph/amp";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      keegancsmith
-      owickstrom
-      ghuntley
-    ];
-    mainProgram = "amp";
-  };
-}
diff --git a/pkgs/by-name/am/ampcode/package.nix b/pkgs/by-name/am/ampcode/package.nix
new file mode 100644
index 000000000000..e90237b1d517
--- /dev/null
+++ b/pkgs/by-name/am/ampcode/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  writeShellApplication,
+  nodejs_22,
+  testers,
+}:
+
+writeShellApplication {
+  name = "amp";
+
+  runtimeInputs = [
+    nodejs_22
+  ];
+
+  text = ''
+    exec npx --yes @sourcegraph/amp "$@"
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = (
+      writeShellApplication {
+        name = "amp";
+        runtimeInputs = [ nodejs_22 ];
+        text = ''exec npx --yes @sourcegraph/amp "$@"'';
+      }
+    );
+    command = "HOME=$(mktemp -d) amp --version";
+  };
+
+  meta = {
+    description = "CLI for Amp, an agentic coding agent in research preview from Sourcegraph";
+    homepage = "https://ampcode.com/";
+    downloadPage = "https://www.npmjs.com/package/@sourcegraph/amp";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      keegancsmith
+      owickstrom
+      ghuntley
+    ];
+    mainProgram = "amp";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0a6acc725d97..b67b6c339362 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -282,6 +282,7 @@ mapAliases {
   androidndkPkgs_23b = lib.warnOnInstantiate "The package set `androidndkPkgs_23b` has been renamed to `androidndkPkgs_23`." androidndkPkgs_23; # Added 2024-07-21
   ankisyncd = throw "ankisyncd is dead, use anki-sync-server instead"; # Added 2024-08-10
   ao = libfive; # Added 2024-10-11
+  amp-cli = ampcode; # Added 2025-07-07
   anbox = throw "'anbox' has been removed as the upstream project is unmaintained, see https://github.com/anbox/.github/blob/main/profile/README.md"; # Added 2025-01-04
   antic = throw "'antic' has been removed as it has been merged into 'flint3'"; # Added 2025-03-28
   anevicon = throw "'anevicon' has been removed because the upstream repository no longer exists"; # Added 2025-01-26
