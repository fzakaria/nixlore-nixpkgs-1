From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] audiobookshelf: move to pkgs/by-name
Date: Thu, 18 Jan 2024 19:30:40 +0000
Message-ID: <281851.patch.6a1c2f683607@nixpkgs.nixlore.dev>
In-Reply-To: <281851@nixpkgs.nixlore.dev>
References: <281851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281851/commits/6a1c2f6836072633b1d246f75c3fefeed27480f6
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/package.nix | 80 ++++++++++++++++++++++
 pkgs/by-name/au/audiobookshelf/source.json |  9 +++
 pkgs/by-name/au/audiobookshelf/update.nu   | 30 ++++++++
 pkgs/by-name/au/audiobookshelf/wrapper.nix | 61 +++++++++++++++++
 pkgs/servers/audiobookshelf/default.nix    | 80 ----------------------
 pkgs/servers/audiobookshelf/source.json    |  9 ---
 pkgs/servers/audiobookshelf/update.nu      | 29 --------
 pkgs/servers/audiobookshelf/wrapper.nix    | 61 -----------------
 pkgs/top-level/all-packages.nix            |  2 -
 9 files changed, 180 insertions(+), 181 deletions(-)
 create mode 100644 pkgs/by-name/au/audiobookshelf/package.nix
 create mode 100644 pkgs/by-name/au/audiobookshelf/source.json
 create mode 100755 pkgs/by-name/au/audiobookshelf/update.nu
 create mode 100644 pkgs/by-name/au/audiobookshelf/wrapper.nix
 delete mode 100644 pkgs/servers/audiobookshelf/default.nix
 delete mode 100644 pkgs/servers/audiobookshelf/source.json
 delete mode 100755 pkgs/servers/audiobookshelf/update.nu
 delete mode 100644 pkgs/servers/audiobookshelf/wrapper.nix

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
new file mode 100644
index 000000000000..01d49a5fee69
--- /dev/null
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  runCommand,
+  buildNpmPackage,
+  nodejs_18,
+  tone,
+  ffmpeg-full,
+  util-linux,
+  python3,
+  getopt
+}:
+
+let
+  nodejs = nodejs_18;
+
+  source = builtins.fromJSON (builtins.readFile ./source.json);
+  pname = "audiobookshelf";
+
+  src = fetchFromGitHub {
+    owner = "advplyr";
+    repo = pname;
+    rev = "refs/tags/v${source.version}";
+    inherit (source) hash;
+  };
+
+  client = buildNpmPackage {
+    pname = "${pname}-client";
+    inherit (source) version;
+
+    src = runCommand "cp-source" {} ''
+      cp -r ${src}/client $out
+    '';
+
+    NODE_OPTIONS = "--openssl-legacy-provider";
+
+    npmBuildScript = "generate";
+    npmDepsHash = source.clientDepsHash;
+  };
+
+  wrapper = import ./wrapper.nix {
+    inherit stdenv ffmpeg-full tone pname nodejs getopt;
+  };
+
+in buildNpmPackage {
+  inherit pname src;
+  inherit (source) version;
+
+  buildInputs = [ util-linux ];
+  nativeBuildInputs = [ python3 ];
+
+  dontNpmBuild = true;
+  npmInstallFlags = [ "--only-production" ];
+  npmDepsHash = source.depsHash;
+
+  installPhase = ''
+    mkdir -p $out/opt/client
+    cp -r index.js server package* node_modules $out/opt/
+    cp -r ${client}/lib/node_modules/${pname}-client/dist $out/opt/client/dist
+    mkdir $out/bin
+
+    echo '${wrapper}' > $out/bin/${pname}
+    echo "  exec ${nodejs}/bin/node $out/opt/index.js" >> $out/bin/${pname}
+
+    chmod +x $out/bin/${pname}
+  '';
+
+  passthru.updateScript = ./update.nu;
+
+  meta = with lib; {
+    homepage = "https://www.audiobookshelf.org/";
+    description = "Self-hosted audiobook and podcast server";
+    changelog = "https://github.com/advplyr/audiobookshelf/releases/tag/v${source.version}";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.jvanbruegge maintainers.adamcstephens ];
+    platforms = platforms.linux;
+    mainProgram = "audiobookshelf";
+  };
+}
diff --git a/pkgs/by-name/au/audiobookshelf/source.json b/pkgs/by-name/au/audiobookshelf/source.json
new file mode 100644
index 000000000000..825d98d847a4
--- /dev/null
+++ b/pkgs/by-name/au/audiobookshelf/source.json
@@ -0,0 +1,9 @@
+{
+  "owner": "advplyr",
+  "repo": "audiobookshelf",
+  "rev": "9a2b93fb377b6c18e2a5fc3a8f6b2ac827907e9a",
+  "hash": "sha256-ROxVAevnxCyND/h1yyXfUeK9v5SEULL8gkR3flTmmW8=",
+  "version": "2.7.1",
+  "depsHash": "sha256-1VVFGc4RPE0FHQX1PeRnvU3cAq9eRYGfJ/0GzMy7Fh4=",
+  "clientDepsHash": "sha256-2t/+IpmgTZglh3SSuYZNUvT1RZCDZGVT2gS57KU1mqA="
+}
diff --git a/pkgs/by-name/au/audiobookshelf/update.nu b/pkgs/by-name/au/audiobookshelf/update.nu
new file mode 100755
index 000000000000..25166c9cf1d1
--- /dev/null
+++ b/pkgs/by-name/au/audiobookshelf/update.nu
@@ -0,0 +1,30 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i nu -p nushell common-updater-scripts prefetch-npm-deps
+
+def main [] {
+  let sourceFile = $"(pwd)/pkgs/by-name/au/audiobookshelf/source.json"
+  let tags = list-git-tags --url=https://github.com/advplyr/audiobookshelf | lines | sort --natural | str replace v ''
+
+  let latest_tag = $tags | last
+  let current_version = open $sourceFile | get version
+
+  if $latest_tag != $current_version {
+    let source = nix-prefetch-github advplyr audiobookshelf --rev $"v($latest_tag)" | from json | merge { version: $latest_tag, depsHash: "", clientDepsHash: ""}
+    $source | save --force $sourceFile
+
+    let srcPath = nix-build $env.PWD -A audiobookshelf.src | complete | get stdout | lines | first
+
+    print $srcPath
+    ls $srcPath
+
+    $source | merge {
+      depsHash: (prefetch-npm-deps $"($srcPath)/package-lock.json"),
+      clientDepsHash: (prefetch-npm-deps $"($srcPath)/client/package-lock.json")
+    } | save --force $sourceFile
+
+    # appease the editorconfig CI check
+    echo "\n" | save --append $sourceFile
+  }
+
+  {before: $current_version, after: $latest_tag}
+}
diff --git a/pkgs/by-name/au/audiobookshelf/wrapper.nix b/pkgs/by-name/au/audiobookshelf/wrapper.nix
new file mode 100644
index 000000000000..787ee5ac4917
--- /dev/null
+++ b/pkgs/by-name/au/audiobookshelf/wrapper.nix
@@ -0,0 +1,61 @@
+{ stdenv, ffmpeg-full, tone, pname, nodejs, getopt }: ''
+    #!${stdenv.shell}
+
+    port=8000
+    host=0.0.0.0
+    config=$(pwd)/config
+    metadata=$(pwd)/metadata
+
+    LONGOPTS=host:,port:,config:,metadata:,help
+    args=$(${getopt}/bin/getopt -l "$LONGOPTS" -o h -- "$@")
+
+    eval set -- "$args"
+
+    while [ $# -ge 1 ]; do
+      case "$1" in
+        --)
+          # No more options left.
+          shift
+          break
+          ;;
+        --host)
+          host="$2"
+          shift
+          ;;
+        --port)
+          port="$2"
+          shift
+          ;;
+        --config)
+          if [[ "''${2:0:1}" = "/" ]]; then
+            config="$2"
+          else
+            config="$(pwd)/$2"
+          fi
+          shift
+          ;;
+        --metadata)
+          if [[ "''${2:0:1}" = "/" ]]; then
+            metadata="$2"
+          else
+            metadata="$(pwd)/$2"
+          fi
+          shift
+          ;;
+        --help|-h)
+          echo "Usage: audiobookshelf [--host <host>] [--port <port>] [--metadata <dir>] [--config <dir>]"
+          exit 0
+          ;;
+      esac
+      shift
+    done
+
+    NODE_ENV=production \
+      SOURCE=nixpkgs \
+      FFMPEG_PATH=${ffmpeg-full}/bin/ffmpeg \
+      FFPROBE_PATH=${ffmpeg-full}/bin/ffprobe \
+      TONE_PATH=${tone}/bin/tone \
+      CONFIG_PATH="$config" \
+      METADATA_PATH="$metadata" \
+      PORT="$port" \
+      HOST="$host" \''
diff --git a/pkgs/servers/audiobookshelf/default.nix b/pkgs/servers/audiobookshelf/default.nix
deleted file mode 100644
index 01d49a5fee69..000000000000
--- a/pkgs/servers/audiobookshelf/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  runCommand,
-  buildNpmPackage,
-  nodejs_18,
-  tone,
-  ffmpeg-full,
-  util-linux,
-  python3,
-  getopt
-}:
-
-let
-  nodejs = nodejs_18;
-
-  source = builtins.fromJSON (builtins.readFile ./source.json);
-  pname = "audiobookshelf";
-
-  src = fetchFromGitHub {
-    owner = "advplyr";
-    repo = pname;
-    rev = "refs/tags/v${source.version}";
-    inherit (source) hash;
-  };
-
-  client = buildNpmPackage {
-    pname = "${pname}-client";
-    inherit (source) version;
-
-    src = runCommand "cp-source" {} ''
-      cp -r ${src}/client $out
-    '';
-
-    NODE_OPTIONS = "--openssl-legacy-provider";
-
-    npmBuildScript = "generate";
-    npmDepsHash = source.clientDepsHash;
-  };
-
-  wrapper = import ./wrapper.nix {
-    inherit stdenv ffmpeg-full tone pname nodejs getopt;
-  };
-
-in buildNpmPackage {
-  inherit pname src;
-  inherit (source) version;
-
-  buildInputs = [ util-linux ];
-  nativeBuildInputs = [ python3 ];
-
-  dontNpmBuild = true;
-  npmInstallFlags = [ "--only-production" ];
-  npmDepsHash = source.depsHash;
-
-  installPhase = ''
-    mkdir -p $out/opt/client
-    cp -r index.js server package* node_modules $out/opt/
-    cp -r ${client}/lib/node_modules/${pname}-client/dist $out/opt/client/dist
-    mkdir $out/bin
-
-    echo '${wrapper}' > $out/bin/${pname}
-    echo "  exec ${nodejs}/bin/node $out/opt/index.js" >> $out/bin/${pname}
-
-    chmod +x $out/bin/${pname}
-  '';
-
-  passthru.updateScript = ./update.nu;
-
-  meta = with lib; {
-    homepage = "https://www.audiobookshelf.org/";
-    description = "Self-hosted audiobook and podcast server";
-    changelog = "https://github.com/advplyr/audiobookshelf/releases/tag/v${source.version}";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.jvanbruegge maintainers.adamcstephens ];
-    platforms = platforms.linux;
-    mainProgram = "audiobookshelf";
-  };
-}
diff --git a/pkgs/servers/audiobookshelf/source.json b/pkgs/servers/audiobookshelf/source.json
deleted file mode 100644
index 825d98d847a4..000000000000
--- a/pkgs/servers/audiobookshelf/source.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "owner": "advplyr",
-  "repo": "audiobookshelf",
-  "rev": "9a2b93fb377b6c18e2a5fc3a8f6b2ac827907e9a",
-  "hash": "sha256-ROxVAevnxCyND/h1yyXfUeK9v5SEULL8gkR3flTmmW8=",
-  "version": "2.7.1",
-  "depsHash": "sha256-1VVFGc4RPE0FHQX1PeRnvU3cAq9eRYGfJ/0GzMy7Fh4=",
-  "clientDepsHash": "sha256-2t/+IpmgTZglh3SSuYZNUvT1RZCDZGVT2gS57KU1mqA="
-}
diff --git a/pkgs/servers/audiobookshelf/update.nu b/pkgs/servers/audiobookshelf/update.nu
deleted file mode 100755
index 005d0193a076..000000000000
--- a/pkgs/servers/audiobookshelf/update.nu
+++ /dev/null
@@ -1,29 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i nu -p nushell common-updater-scripts prefetch-npm-deps
-
-def main [] {
-  let tags = list-git-tags --url=https://github.com/advplyr/audiobookshelf | lines | sort --natural | str replace v ''
-
-  let latest_tag = $tags | last
-  let current_version = open ./pkgs/servers/audiobookshelf/source.json | get version
-
-  if $latest_tag != $current_version {
-    let source = nix-prefetch-github advplyr audiobookshelf --rev $"v($latest_tag)" | from json | merge { version: $latest_tag, depsHash: "", clientDepsHash: ""}
-    $source | save --force $"(pwd)/pkgs/servers/audiobookshelf/source.json"
-
-    let srcPath = nix-build $env.PWD -A audiobookshelf.src | complete | get stdout | lines | first
-
-    print $srcPath
-    ls $srcPath
-
-    $source | merge {
-      depsHash: (prefetch-npm-deps $"($srcPath)/package-lock.json"),
-      clientDepsHash: (prefetch-npm-deps $"($srcPath)/client/package-lock.json")
-    } | save --force $"(pwd)/pkgs/servers/audiobookshelf/source.json"
-
-    # appease the editorconfig CI check
-    echo "\n" | save --append $"(pwd)/pkgs/servers/audiobookshelf/source.json"
-  }
-
-  {before: $current_version, after: $latest_tag}
-}
diff --git a/pkgs/servers/audiobookshelf/wrapper.nix b/pkgs/servers/audiobookshelf/wrapper.nix
deleted file mode 100644
index 787ee5ac4917..000000000000
--- a/pkgs/servers/audiobookshelf/wrapper.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ stdenv, ffmpeg-full, tone, pname, nodejs, getopt }: ''
-    #!${stdenv.shell}
-
-    port=8000
-    host=0.0.0.0
-    config=$(pwd)/config
-    metadata=$(pwd)/metadata
-
-    LONGOPTS=host:,port:,config:,metadata:,help
-    args=$(${getopt}/bin/getopt -l "$LONGOPTS" -o h -- "$@")
-
-    eval set -- "$args"
-
-    while [ $# -ge 1 ]; do
-      case "$1" in
-        --)
-          # No more options left.
-          shift
-          break
-          ;;
-        --host)
-          host="$2"
-          shift
-          ;;
-        --port)
-          port="$2"
-          shift
-          ;;
-        --config)
-          if [[ "''${2:0:1}" = "/" ]]; then
-            config="$2"
-          else
-            config="$(pwd)/$2"
-          fi
-          shift
-          ;;
-        --metadata)
-          if [[ "''${2:0:1}" = "/" ]]; then
-            metadata="$2"
-          else
-            metadata="$(pwd)/$2"
-          fi
-          shift
-          ;;
-        --help|-h)
-          echo "Usage: audiobookshelf [--host <host>] [--port <port>] [--metadata <dir>] [--config <dir>]"
-          exit 0
-          ;;
-      esac
-      shift
-    done
-
-    NODE_ENV=production \
-      SOURCE=nixpkgs \
-      FFMPEG_PATH=${ffmpeg-full}/bin/ffmpeg \
-      FFPROBE_PATH=${ffmpeg-full}/bin/ffprobe \
-      TONE_PATH=${tone}/bin/tone \
-      CONFIG_PATH="$config" \
-      METADATA_PATH="$metadata" \
-      PORT="$port" \
-      HOST="$host" \''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 961f8c4d61cd..cab33571a1a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1721,8 +1721,6 @@ with pkgs;
 
   audible-cli = callPackage ../tools/misc/audible-cli { };
 
-  audiobookshelf = callPackage ../servers/audiobookshelf { };
-
   auditwheel = with python3Packages; toPythonApplication auditwheel;
 
   amidst = callPackage ../tools/games/minecraft/amidst { };
