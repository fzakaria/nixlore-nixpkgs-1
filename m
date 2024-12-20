From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.sniprun: move to separate folder
Date: Fri, 20 Dec 2024 05:03:01 +0000
Message-ID: <366711.patch.3aba35bfd923@nixpkgs.nixlore.dev>
In-Reply-To: <366711@nixpkgs.nixlore.dev>
References: <366711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366711/commits/3aba35bfd923e4644a7f11c4866f7665b8e5bfaf
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already wasn't in generated or plugin list, had to be manually updated.
Moving to callPackage in overrides with update script support.
---
 .../editors/vim/plugins/overrides.nix         | 57 +-------------
 .../plugins/patches/sniprun/fix-paths.patch   | 15 ----
 .../editors/vim/plugins/sniprun/default.nix   | 77 +++++++++++++++++++
 .../vim/plugins/sniprun/fix-paths.patch       | 15 ++++
 4 files changed, 93 insertions(+), 71 deletions(-)
 delete mode 100644 pkgs/applications/editors/vim/plugins/patches/sniprun/fix-paths.patch
 create mode 100644 pkgs/applications/editors/vim/plugins/sniprun/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/sniprun/fix-paths.patch

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 1530e2f009c3..f8b5a17cf185 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2863,62 +2863,7 @@ in
     ];
   };
 
-  sniprun =
-    let
-      version = "1.3.16";
-      src = fetchFromGitHub {
-        owner = "michaelb";
-        repo = "sniprun";
-        rev = "refs/tags/v${version}";
-        hash = "sha256-2rVeBUkdLXUiHkd8slyiLTYQBKwgMQvIi/uyCToVBYA=";
-      };
-      sniprun-bin = rustPlatform.buildRustPackage {
-        pname = "sniprun-bin";
-        inherit version src;
-
-        buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-          darwin.apple_sdk.frameworks.Security
-        ];
-
-        cargoHash = "sha256-eZcWS+DWec0V9G6hBnZRUNcb3uZeSiBhn4Ed9KodFV8=";
-
-        nativeBuildInputs = [ makeWrapper ];
-
-        postInstall = ''
-          wrapProgram $out/bin/sniprun \
-            --prefix PATH ${
-              lib.makeBinPath [
-                bashInteractive
-                coreutils
-                curl
-                gnugrep
-                gnused
-                procps
-              ]
-            }
-        '';
-
-        doCheck = false;
-      };
-    in
-    buildVimPlugin {
-      pname = "sniprun";
-      inherit version src;
-
-      patches = [ ./patches/sniprun/fix-paths.patch ];
-      postPatch = ''
-        substituteInPlace lua/sniprun.lua --replace '@sniprun_bin@' ${sniprun-bin}
-      '';
-
-      propagatedBuildInputs = [ sniprun-bin ];
-
-      meta = {
-        homepage = "https://github.com/michaelb/sniprun/";
-        changelog = "https://github.com/michaelb/sniprun/blob/v${version}/CHANGELOG.md";
-        maintainers = with lib.maintainers; [ GaetanLepage ];
-      };
-      nvimRequireCheck = "sniprun";
-    };
+  sniprun = callPackage ./sniprun { };
 
   # The GitHub repository returns 404, which breaks the update script
   Spacegray-vim = buildVimPlugin {
diff --git a/pkgs/applications/editors/vim/plugins/patches/sniprun/fix-paths.patch b/pkgs/applications/editors/vim/plugins/patches/sniprun/fix-paths.patch
deleted file mode 100644
index f444a80437bc..000000000000
--- a/pkgs/applications/editors/vim/plugins/patches/sniprun/fix-paths.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/lua/sniprun.lua b/lua/sniprun.lua
-index 49be442..1834566 100644
---- a/lua/sniprun.lua
-+++ b/lua/sniprun.lua
-@@ -3,9 +3,7 @@ M.ping_anwsered = 0
- M.info_floatwin = {}
- 
- -- See https://github.com/tjdevries/rofl.nvim/blob/632c10f2ec7c56882a3f7eda8849904bcac6e8af/lua/rofl.lua
--local binary_path = vim.fn.fnamemodify(
--        vim.api.nvim_get_runtime_file("lua/sniprun.lua", false)[1], ":h:h")
--    .. "/target/release/sniprun"
-+local binary_path = "@sniprun_bin@/bin/sniprun"
- 
- local sniprun_path = vim.fn.fnamemodify(vim.api.nvim_get_runtime_file("lua/sniprun.lua", false)[1], ":p:h") .. "/.."
- 
diff --git a/pkgs/applications/editors/vim/plugins/sniprun/default.nix b/pkgs/applications/editors/vim/plugins/sniprun/default.nix
new file mode 100644
index 000000000000..8ea4a90ca87f
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/sniprun/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  vimUtils,
+  makeWrapper,
+  bashInteractive,
+  coreutils,
+  curl,
+  gnugrep,
+  gnused,
+  procps,
+}:
+let
+  version = "1.3.16";
+  src = fetchFromGitHub {
+    owner = "michaelb";
+    repo = "sniprun";
+    tag = "v${version}";
+    hash = "sha256-2rVeBUkdLXUiHkd8slyiLTYQBKwgMQvIi/uyCToVBYA=";
+  };
+  sniprun-bin = rustPlatform.buildRustPackage {
+    pname = "sniprun-bin";
+    inherit version src;
+
+    cargoHash = "sha256-eZcWS+DWec0V9G6hBnZRUNcb3uZeSiBhn4Ed9KodFV8=";
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    postInstall = ''
+      wrapProgram $out/bin/sniprun \
+        --prefix PATH ${
+          lib.makeBinPath [
+            bashInteractive
+            coreutils
+            curl
+            gnugrep
+            gnused
+            procps
+          ]
+        }
+    '';
+
+    doCheck = false;
+  };
+in
+vimUtils.buildVimPlugin {
+  pname = "sniprun";
+  inherit version src;
+
+  patches = [ ./fix-paths.patch ];
+
+  postPatch = ''
+    substituteInPlace lua/sniprun.lua --replace '@sniprun_bin@' ${sniprun-bin}
+  '';
+
+  propagatedBuildInputs = [ sniprun-bin ];
+
+  nvimRequireCheck = "sniprun";
+
+  passthru = {
+    updateScript = nix-update-script {
+      attrPath = "vimPlugins.sniprun.sniprun-bin";
+    };
+
+    # needed for the update script
+    inherit sniprun-bin;
+  };
+
+  meta = {
+    homepage = "https://github.com/michaelb/sniprun/";
+    changelog = "https://github.com/michaelb/sniprun/blob/${src.tag}/CHANGELOG.md";
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/applications/editors/vim/plugins/sniprun/fix-paths.patch b/pkgs/applications/editors/vim/plugins/sniprun/fix-paths.patch
new file mode 100644
index 000000000000..f444a80437bc
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/sniprun/fix-paths.patch
@@ -0,0 +1,15 @@
+diff --git a/lua/sniprun.lua b/lua/sniprun.lua
+index 49be442..1834566 100644
+--- a/lua/sniprun.lua
++++ b/lua/sniprun.lua
+@@ -3,9 +3,7 @@ M.ping_anwsered = 0
+ M.info_floatwin = {}
+ 
+ -- See https://github.com/tjdevries/rofl.nvim/blob/632c10f2ec7c56882a3f7eda8849904bcac6e8af/lua/rofl.lua
+-local binary_path = vim.fn.fnamemodify(
+-        vim.api.nvim_get_runtime_file("lua/sniprun.lua", false)[1], ":h:h")
+-    .. "/target/release/sniprun"
++local binary_path = "@sniprun_bin@/bin/sniprun"
+ 
+ local sniprun_path = vim.fn.fnamemodify(vim.api.nvim_get_runtime_file("lua/sniprun.lua", false)[1], ":p:h") .. "/.."
+ 
