From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] beets: modernize
Date: Thu, 20 Mar 2025 00:07:42 +0000
Message-ID: <391408.patch.d29bd55ff124@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/d29bd55ff12474d856b697d3f75ab03ca8c3661a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3338a93f448c158069981917a7a95549c92f6f38)
---
 pkgs/tools/audio/beets/common.nix  | 7 +++++--
 pkgs/tools/audio/beets/default.nix | 2 +-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index 07db91eba091..989796bdbfdc 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -8,6 +8,7 @@
   gst_all_1,
   python3Packages,
   sphinxHook,
+  writableTmpDirAsHomeHook,
   runtimeShell,
   writeScript,
 
@@ -145,6 +146,9 @@ python3Packages.buildPythonApplication {
       rarfile
       responses
     ]
+    ++ [
+      writableTmpDirAsHomeHook
+    ]
     ++ pluginWrapperBins;
 
   __darwinAllowLocalNetworking = true;
@@ -170,8 +174,7 @@ python3Packages.buildPythonApplication {
       | sort -u > plugins_available
     ${diffPlugins (attrNames builtinPlugins) "plugins_available"}
 
-    export BEETS_TEST_SHELL="${bashInteractive}/bin/bash --norc"
-    export HOME="$(mktemp -d)"
+    export BEETS_TEST_SHELL="${lib.getExe bashInteractive} --norc"
 
     env EDITOR="${writeScript "beetconfig.sh" ''
       #!${runtimeShell}
diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index 74abd34e13b7..a9cd1a9bdfb9 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -38,7 +38,7 @@ lib.makeExtensible (self: {
     src = fetchFromGitHub {
       owner = "beetbox";
       repo = "beets";
-      rev = "v${version}";
+      tag = "v${version}";
       hash = "sha256-jhwXRgUUQJgQ/PLwvY1UfHCJ9UC8DcdBpE/janao0RM=";
     };
   };
