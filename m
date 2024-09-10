From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] fetchSteam: init builder (derived from nix-community)
Date: Tue, 10 Sep 2024 20:28:33 +0000
Message-ID: <341095.patch.972b1348dad9@nixpkgs.nixlore.dev>
In-Reply-To: <341095@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095/commits/972b1348dad98d6d88e51ebf5404a4eb5f13d888
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/fetchers.chapter.md     | 28 +++++++++++
 pkgs/build-support/fetchsteam/default.nix | 60 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 3 files changed, 90 insertions(+)
 create mode 100644 pkgs/build-support/fetchsteam/default.nix

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index 21cadfaa21fa..7af065e4f0df 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -888,3 +888,31 @@ fetchtorrent {
 - `config`: When using `transmission` as the `backend`, a json configuration can
   be supplied to transmission. Refer to the [upstream documentation](https://github.com/transmission/transmission/blob/main/docs/Editing-Configuration-Files.md) for information on how to configure.
 
+## `fetchSteam` ${#fetchsteam}
+
+`fetchSteam` expects at least three arguments: `app`, `depot`, and `manifest`. Use [SteamDB](https://steamdb.info/) to find these values. `fetchSteam` only supports anonymous accounts.
+
+```nix
+{ fetchSteam }:
+
+fetchSteam {
+  name = "steamvr-linux-depot";
+  app = 250820;
+  depot = 250823;
+  manifest = 5747149350848671194;
+  hash = "sha256-q3jasX/prYhs+Vs7Ofru2N3WVxf/0tGlqTd5SvKRm10=";
+}
+```
+
+### Parameters {#fetchsteam-parameters}
+
+- `name` (string): The name of the resulting derivation. Defaults to `"${app}-${depot}-${manifest}-depot"`.
+- `app` (integer): The Steam app ID
+- `depot` (integer): The Steam depot ID
+- `manifest` (integer): The Steam manifest ID
+- `branch` (string): Optional. The branch to download from. Cannot require a password. Defaults to none.
+- `language` (string): Optional. The language for which to download the game. Defaults to DepotDownloader's default (english).
+- `lowViolence` (boolean): Optional. Whether to download low-violence variations. Defaults to `false`.
+- `fileList` (list of string): Optional. A list of files to download. Defaults to all files.
+- `fileListRegex` (boolean): Optional. Whether `fileList` should be treated as a list of regular expressions to match the paths of the files. Defaults to `false`.
+- `debug` (boolean): Optional. Prints additional debug information. Defaults to `false`.
diff --git a/pkgs/build-support/fetchsteam/default.nix b/pkgs/build-support/fetchsteam/default.nix
new file mode 100644
index 000000000000..e1f47789b8cb
--- /dev/null
+++ b/pkgs/build-support/fetchsteam/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  runCommand,
+  depotdownloader,
+  cacert,
+  writeText,
+}:
+
+{
+  name ? "${toString app}-${toString depot}-${toString manifest}-depot",
+  app,
+  depot,
+  manifest,
+  branch ? null,
+  language ? null,
+  lowViolence ? false,
+  fileList ? [ ],
+  fileListRegex ? false,
+  debug ? false,
+  hash ? lib.fakeHash,
+}:
+
+runCommand name
+  {
+    nativeBuildInputs = [ depotdownloader ];
+
+    env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+    outputHash = hash;
+    outputHashMode = "recursive";
+  }
+  ''
+    # Hack to prevent DepotDownloader from crashing trying to write to ~/.local/share/
+    export HOME=$(mktemp -d)
+
+    DepotDownloader \
+      -app "${toString app}" \
+      -depot "${toString depot}" \
+      -manifest "${toString manifest}" \
+      ${lib.optionalString (branch != null) "-beta ${branch}"} \
+      ${lib.optionalString (language != null) "-language ${language}"} \
+      ${lib.optionalString lowViolence "-lowviolence"} \
+      ${
+        lib.optionalString (fileList != [ ]) (
+          (lib.optionalString fileListRegex "regex:")
+          + (writeText "steam-file-list-${name}.txt" (lib.concatStringsSep "\n" fileList))
+        )
+      } \
+      ${lib.optionalString debug "-debug"} \
+      -loginid ${
+        # From DepotDownloader help:
+        #   -loginid <#> - a unique 32-bit integer Steam LogonID in decimal, required if running multiple instances of DepotDownloader concurrently.
+        # We are running multiple instances of DepotDownloader concurrently, so this is required.
+        # Setting this to the manifest mod 2^32 will almost always result in a deterministic unique value.
+        # Nix doesn't have a builtin for mod, so we have to do it manually.
+        toString (manifest - (manifest / 4294967295) * 4294967295)
+      } \
+      -dir $out
+    rm -rf $out/.DepotDownloader
+  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20e9922915cc..70b40a6057d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -571,6 +571,8 @@ with pkgs;
 
   fetchs3 = callPackage ../build-support/fetchs3 { };
 
+  fetchSteam = callPackage ../build-support/fetchsteam { };
+
   fetchtorrent = callPackage ../build-support/fetchtorrent { };
 
   fetchsvn = if stdenv.buildPlatform != stdenv.hostPlatform
