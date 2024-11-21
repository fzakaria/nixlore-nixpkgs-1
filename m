From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] botamusique: move to by-name
Date: Thu, 21 Nov 2024 08:48:33 +0000
Message-ID: <357828.patch.427ffbc994f5@nixpkgs.nixlore.dev>
In-Reply-To: <357828@nixpkgs.nixlore.dev>
References: <357828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357828/commits/427ffbc994f51b26922b47e25bf3c97bdedd7c55
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../botamusique/catch-invalid-versions.patch  |  24 +++
 .../bo/botamusique/no-runtime-update.patch    |  12 ++
 pkgs/by-name/bo/botamusique/package.nix       | 157 ++++++++++++++++++
 pkgs/by-name/bo/botamusique/src.json          |  13 ++
 .../unconditional-relative-state-paths.patch  |  22 +++
 .../botamusique/catch-invalid-versions.patch  |  24 ---
 pkgs/tools/audio/botamusique/default.nix      | 157 ------------------
 .../audio/botamusique/no-runtime-update.patch |  12 --
 pkgs/tools/audio/botamusique/src.json         |  13 --
 .../unconditional-relative-state-paths.patch  |  22 ---
 pkgs/top-level/all-packages.nix               |  13 --
 11 files changed, 228 insertions(+), 241 deletions(-)
 create mode 100644 pkgs/by-name/bo/botamusique/catch-invalid-versions.patch
 create mode 100644 pkgs/by-name/bo/botamusique/no-runtime-update.patch
 create mode 100644 pkgs/by-name/bo/botamusique/package.nix
 create mode 100644 pkgs/by-name/bo/botamusique/src.json
 create mode 100644 pkgs/by-name/bo/botamusique/unconditional-relative-state-paths.patch
 delete mode 100644 pkgs/tools/audio/botamusique/catch-invalid-versions.patch
 delete mode 100644 pkgs/tools/audio/botamusique/default.nix
 delete mode 100644 pkgs/tools/audio/botamusique/no-runtime-update.patch
 delete mode 100644 pkgs/tools/audio/botamusique/src.json
 delete mode 100644 pkgs/tools/audio/botamusique/unconditional-relative-state-paths.patch

diff --git a/pkgs/by-name/bo/botamusique/catch-invalid-versions.patch b/pkgs/by-name/bo/botamusique/catch-invalid-versions.patch
new file mode 100644
index 000000000000..39b9aae8514c
--- /dev/null
+++ b/pkgs/by-name/bo/botamusique/catch-invalid-versions.patch
@@ -0,0 +1,24 @@
+diff --git a/mumbleBot.py b/mumbleBot.py
+index 11bc480..7395f41 100644
+--- a/mumbleBot.py
++++ b/mumbleBot.py
+@@ -188,11 +188,14 @@ class MumbleBot:
+             th.start()
+ 
+         last_startup_version = var.db.get("bot", "version", fallback=None)
+-        if not last_startup_version or version.parse(last_startup_version) < version.parse(self.version):
+-            var.db.set("bot", "version", self.version)
+-            if var.config.getboolean("bot", "auto_check_update"):
+-                changelog = util.fetch_changelog()
+-                self.send_channel_msg(tr("update_successful", version=self.version, changelog=changelog))
++        try:
++            if not last_startup_version or version.parse(last_startup_version) < version.parse(self.version):
++                var.db.set("bot", "version", self.version)
++                if var.config.getboolean("bot", "auto_check_update"):
++                    changelog = util.fetch_changelog()
++                    self.send_channel_msg(tr("update_successful", version=self.version, changelog=changelog))
++        except version.InvalidVersion:
++            pass
+ 
+     # Set the CTRL+C shortcut
+     def ctrl_caught(self, signal, frame):
diff --git a/pkgs/by-name/bo/botamusique/no-runtime-update.patch b/pkgs/by-name/bo/botamusique/no-runtime-update.patch
new file mode 100644
index 000000000000..8fc8580fce83
--- /dev/null
+++ b/pkgs/by-name/bo/botamusique/no-runtime-update.patch
@@ -0,0 +1,12 @@
+diff --git a/util.py b/util.py
+index bfec1ed..5147757 100644
+--- a/util.py
++++ b/util.py
+@@ -132,6 +132,7 @@ def check_update(current_version):
+ 
+ 
+ def update(current_version):
++    return "Can't update Nix installation at runtime"
+     global log
+ 
+     target = var.config.get('bot', 'target_version')
diff --git a/pkgs/by-name/bo/botamusique/package.nix b/pkgs/by-name/bo/botamusique/package.nix
new file mode 100644
index 000000000000..86cb6e222945
--- /dev/null
+++ b/pkgs/by-name/bo/botamusique/package.nix
@@ -0,0 +1,157 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python3Packages
+, ffmpeg-headless
+, makeWrapper
+, nixosTests
+, nodejs
+, npmHooks
+, fetchNpmDeps
+
+# For the update script
+, coreutils
+, curl
+, nix-prefetch-git
+, prefetch-npm-deps
+, jq
+, writeShellScript
+}:
+let
+  srcJson = lib.importJSON ./src.json;
+  src = fetchFromGitHub {
+    owner = "azlux";
+    repo = "botamusique";
+    inherit (srcJson) rev sha256;
+  };
+
+  # Python needed to instantiate the html templates
+  buildPython = python3Packages.python.withPackages (ps: [ ps.jinja2 ]);
+in
+
+stdenv.mkDerivation rec {
+  pname = "botamusique";
+  version = srcJson.version;
+
+  inherit src;
+
+  npmDeps = fetchNpmDeps {
+    src = "${src}/web";
+    hash = srcJson.npmDepsHash;
+  };
+
+  npmRoot = "web";
+
+  patches = [
+    # botamusique by default resolves relative state paths by first checking
+    # whether it exists in the working directory, then falls back to using the
+    # installation directory. With Nix however, the installation directory is
+    # not writable, so that won't work. So we change this so that it uses
+    # relative paths unconditionally, whether they exist or not.
+    ./unconditional-relative-state-paths.patch
+
+    # We can't update the package at runtime with NixOS, so this patch makes
+    # the !update command mention that
+    ./no-runtime-update.patch
+
+    # Fix passing of invalid "git" version into version.parse, which results
+    # in an InvalidVersion exception. The upstream fix is insufficient, so
+    # we carry the correct patch downstream for now.
+    ./catch-invalid-versions.patch
+  ];
+
+  postPatch = ''
+    # However, the function that's patched above is also used for
+    # configuration.default.ini, which is in the installation directory
+    # after all. So we need to counter-patch it here so it can find it absolutely
+    substituteInPlace mumbleBot.py \
+      --replace "configuration.default.ini" "$out/share/botamusique/configuration.default.ini" \
+      --replace "version = 'git'" "version = '${version}'"
+  '';
+
+  NODE_OPTIONS = "--openssl-legacy-provider";
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    npmHooks.npmConfigHook
+    python3Packages.wrapPython
+  ];
+
+  pythonPath = with python3Packages; [
+    flask
+    magic
+    mutagen
+    packaging
+    pillow
+    pymumble
+    pyradios
+    requests
+    yt-dlp
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Generates artifacts in ./static
+    (
+      cd web
+      npm run build
+    )
+
+    # Fills out http templates
+    ${buildPython}/bin/python scripts/translate_templates.py --lang-dir lang/ --template-dir templates/
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share $out/bin
+    cp -r . $out/share/botamusique
+    chmod +x $out/share/botamusique/mumbleBot.py
+    wrapPythonProgramsIn $out/share/botamusique "$out $pythonPath"
+
+    # Convenience binary and wrap with ffmpeg dependency
+    makeWrapper $out/share/botamusique/mumbleBot.py $out/bin/botamusique \
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg-headless ]}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = writeShellScript "botamusique-updater" ''
+    export PATH=${lib.makeBinPath [ coreutils curl nix-prefetch-git jq prefetch-npm-deps ]}
+    set -ex
+
+    OWNER=azlux
+    REPO=botamusique
+    VERSION="$(curl https://api.github.com/repos/$OWNER/$REPO/releases/latest | jq -r '.tag_name')"
+
+    nix-prefetch-git --rev "$VERSION" --url https://github.com/$OWNER/$REPO | \
+      jq > "${toString ./src.json}" \
+        --arg version "$VERSION" \
+        '.version |= $version'
+    path="$(jq '.path' -r < "${toString ./src.json}")"
+
+    tmp="$(mktemp -d)"
+    trap 'rm -rf "$tmp"' exit
+
+    npmHash="$(prefetch-npm-deps $path/web/package-lock.json)"
+    jq '. + { npmDepsHash: "'"$npmHash"'" }' < "${toString ./src.json}" > "$tmp/src.json"
+    mv "$tmp/src.json" "${toString ./src.json}"
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) botamusique;
+  };
+
+  meta = with lib; {
+    description = "Bot to play youtube / soundcloud / radio / local music on Mumble";
+    homepage = "https://github.com/azlux/botamusique";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = [ ];
+    mainProgram = "botamusique";
+  };
+}
diff --git a/pkgs/by-name/bo/botamusique/src.json b/pkgs/by-name/bo/botamusique/src.json
new file mode 100644
index 000000000000..034129ab9956
--- /dev/null
+++ b/pkgs/by-name/bo/botamusique/src.json
@@ -0,0 +1,13 @@
+{
+  "url": "https://github.com/azlux/botamusique",
+  "rev": "9b9b4e40ce7b077ebfa3b9be08d32025d1e43bc3",
+  "date": "2021-10-27T02:29:59+02:00",
+  "path": "/nix/store/9gxn2bw0757yrmx0xhhwq642lixyy88x-botamusique",
+  "sha256": "07n6nyi84ddqp2x8xrds7q83yfqapl5qhkcprzjsmvxhv4a3ar8q",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "leaveDotGit": false,
+  "version": "7.2.2",
+  "npmDepsHash": "sha256-IzEO7TFqIZUkhNGf0pnHbK/WFexF27RPD9lkYvmFmDw="
+}
diff --git a/pkgs/by-name/bo/botamusique/unconditional-relative-state-paths.patch b/pkgs/by-name/bo/botamusique/unconditional-relative-state-paths.patch
new file mode 100644
index 000000000000..3642a034fc88
--- /dev/null
+++ b/pkgs/by-name/bo/botamusique/unconditional-relative-state-paths.patch
@@ -0,0 +1,22 @@
+diff --git a/util.py b/util.py
+index bfec1ed..0546772 100644
+--- a/util.py
++++ b/util.py
+@@ -22,16 +22,7 @@ log = logging.getLogger("bot")
+ 
+ 
+ def solve_filepath(path):
+-    if not path:
+-        return ''
+-
+-    if path[0] == '/':
+-        return path
+-    elif os.path.exists(path):
+-        return path
+-    else:
+-        mydir = os.path.dirname(os.path.realpath(__file__))
+-        return mydir + '/' + path
++    return path
+ 
+ 
+ def get_recursive_file_list_sorted(path):
diff --git a/pkgs/tools/audio/botamusique/catch-invalid-versions.patch b/pkgs/tools/audio/botamusique/catch-invalid-versions.patch
deleted file mode 100644
index 39b9aae8514c..000000000000
--- a/pkgs/tools/audio/botamusique/catch-invalid-versions.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/mumbleBot.py b/mumbleBot.py
-index 11bc480..7395f41 100644
---- a/mumbleBot.py
-+++ b/mumbleBot.py
-@@ -188,11 +188,14 @@ class MumbleBot:
-             th.start()
- 
-         last_startup_version = var.db.get("bot", "version", fallback=None)
--        if not last_startup_version or version.parse(last_startup_version) < version.parse(self.version):
--            var.db.set("bot", "version", self.version)
--            if var.config.getboolean("bot", "auto_check_update"):
--                changelog = util.fetch_changelog()
--                self.send_channel_msg(tr("update_successful", version=self.version, changelog=changelog))
-+        try:
-+            if not last_startup_version or version.parse(last_startup_version) < version.parse(self.version):
-+                var.db.set("bot", "version", self.version)
-+                if var.config.getboolean("bot", "auto_check_update"):
-+                    changelog = util.fetch_changelog()
-+                    self.send_channel_msg(tr("update_successful", version=self.version, changelog=changelog))
-+        except version.InvalidVersion:
-+            pass
- 
-     # Set the CTRL+C shortcut
-     def ctrl_caught(self, signal, frame):
diff --git a/pkgs/tools/audio/botamusique/default.nix b/pkgs/tools/audio/botamusique/default.nix
deleted file mode 100644
index 86cb6e222945..000000000000
--- a/pkgs/tools/audio/botamusique/default.nix
+++ /dev/null
@@ -1,157 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, python3Packages
-, ffmpeg-headless
-, makeWrapper
-, nixosTests
-, nodejs
-, npmHooks
-, fetchNpmDeps
-
-# For the update script
-, coreutils
-, curl
-, nix-prefetch-git
-, prefetch-npm-deps
-, jq
-, writeShellScript
-}:
-let
-  srcJson = lib.importJSON ./src.json;
-  src = fetchFromGitHub {
-    owner = "azlux";
-    repo = "botamusique";
-    inherit (srcJson) rev sha256;
-  };
-
-  # Python needed to instantiate the html templates
-  buildPython = python3Packages.python.withPackages (ps: [ ps.jinja2 ]);
-in
-
-stdenv.mkDerivation rec {
-  pname = "botamusique";
-  version = srcJson.version;
-
-  inherit src;
-
-  npmDeps = fetchNpmDeps {
-    src = "${src}/web";
-    hash = srcJson.npmDepsHash;
-  };
-
-  npmRoot = "web";
-
-  patches = [
-    # botamusique by default resolves relative state paths by first checking
-    # whether it exists in the working directory, then falls back to using the
-    # installation directory. With Nix however, the installation directory is
-    # not writable, so that won't work. So we change this so that it uses
-    # relative paths unconditionally, whether they exist or not.
-    ./unconditional-relative-state-paths.patch
-
-    # We can't update the package at runtime with NixOS, so this patch makes
-    # the !update command mention that
-    ./no-runtime-update.patch
-
-    # Fix passing of invalid "git" version into version.parse, which results
-    # in an InvalidVersion exception. The upstream fix is insufficient, so
-    # we carry the correct patch downstream for now.
-    ./catch-invalid-versions.patch
-  ];
-
-  postPatch = ''
-    # However, the function that's patched above is also used for
-    # configuration.default.ini, which is in the installation directory
-    # after all. So we need to counter-patch it here so it can find it absolutely
-    substituteInPlace mumbleBot.py \
-      --replace "configuration.default.ini" "$out/share/botamusique/configuration.default.ini" \
-      --replace "version = 'git'" "version = '${version}'"
-  '';
-
-  NODE_OPTIONS = "--openssl-legacy-provider";
-
-  nativeBuildInputs = [
-    makeWrapper
-    nodejs
-    npmHooks.npmConfigHook
-    python3Packages.wrapPython
-  ];
-
-  pythonPath = with python3Packages; [
-    flask
-    magic
-    mutagen
-    packaging
-    pillow
-    pymumble
-    pyradios
-    requests
-    yt-dlp
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    # Generates artifacts in ./static
-    (
-      cd web
-      npm run build
-    )
-
-    # Fills out http templates
-    ${buildPython}/bin/python scripts/translate_templates.py --lang-dir lang/ --template-dir templates/
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share $out/bin
-    cp -r . $out/share/botamusique
-    chmod +x $out/share/botamusique/mumbleBot.py
-    wrapPythonProgramsIn $out/share/botamusique "$out $pythonPath"
-
-    # Convenience binary and wrap with ffmpeg dependency
-    makeWrapper $out/share/botamusique/mumbleBot.py $out/bin/botamusique \
-      --prefix PATH : ${lib.makeBinPath [ ffmpeg-headless ]}
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = writeShellScript "botamusique-updater" ''
-    export PATH=${lib.makeBinPath [ coreutils curl nix-prefetch-git jq prefetch-npm-deps ]}
-    set -ex
-
-    OWNER=azlux
-    REPO=botamusique
-    VERSION="$(curl https://api.github.com/repos/$OWNER/$REPO/releases/latest | jq -r '.tag_name')"
-
-    nix-prefetch-git --rev "$VERSION" --url https://github.com/$OWNER/$REPO | \
-      jq > "${toString ./src.json}" \
-        --arg version "$VERSION" \
-        '.version |= $version'
-    path="$(jq '.path' -r < "${toString ./src.json}")"
-
-    tmp="$(mktemp -d)"
-    trap 'rm -rf "$tmp"' exit
-
-    npmHash="$(prefetch-npm-deps $path/web/package-lock.json)"
-    jq '. + { npmDepsHash: "'"$npmHash"'" }' < "${toString ./src.json}" > "$tmp/src.json"
-    mv "$tmp/src.json" "${toString ./src.json}"
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) botamusique;
-  };
-
-  meta = with lib; {
-    description = "Bot to play youtube / soundcloud / radio / local music on Mumble";
-    homepage = "https://github.com/azlux/botamusique";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = [ ];
-    mainProgram = "botamusique";
-  };
-}
diff --git a/pkgs/tools/audio/botamusique/no-runtime-update.patch b/pkgs/tools/audio/botamusique/no-runtime-update.patch
deleted file mode 100644
index 8fc8580fce83..000000000000
--- a/pkgs/tools/audio/botamusique/no-runtime-update.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/util.py b/util.py
-index bfec1ed..5147757 100644
---- a/util.py
-+++ b/util.py
-@@ -132,6 +132,7 @@ def check_update(current_version):
- 
- 
- def update(current_version):
-+    return "Can't update Nix installation at runtime"
-     global log
- 
-     target = var.config.get('bot', 'target_version')
diff --git a/pkgs/tools/audio/botamusique/src.json b/pkgs/tools/audio/botamusique/src.json
deleted file mode 100644
index 034129ab9956..000000000000
--- a/pkgs/tools/audio/botamusique/src.json
+++ /dev/null
@@ -1,13 +0,0 @@
-{
-  "url": "https://github.com/azlux/botamusique",
-  "rev": "9b9b4e40ce7b077ebfa3b9be08d32025d1e43bc3",
-  "date": "2021-10-27T02:29:59+02:00",
-  "path": "/nix/store/9gxn2bw0757yrmx0xhhwq642lixyy88x-botamusique",
-  "sha256": "07n6nyi84ddqp2x8xrds7q83yfqapl5qhkcprzjsmvxhv4a3ar8q",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false,
-  "version": "7.2.2",
-  "npmDepsHash": "sha256-IzEO7TFqIZUkhNGf0pnHbK/WFexF27RPD9lkYvmFmDw="
-}
diff --git a/pkgs/tools/audio/botamusique/unconditional-relative-state-paths.patch b/pkgs/tools/audio/botamusique/unconditional-relative-state-paths.patch
deleted file mode 100644
index 3642a034fc88..000000000000
--- a/pkgs/tools/audio/botamusique/unconditional-relative-state-paths.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/util.py b/util.py
-index bfec1ed..0546772 100644
---- a/util.py
-+++ b/util.py
-@@ -22,16 +22,7 @@ log = logging.getLogger("bot")
- 
- 
- def solve_filepath(path):
--    if not path:
--        return ''
--
--    if path[0] == '/':
--        return path
--    elif os.path.exists(path):
--        return path
--    else:
--        mydir = os.path.dirname(os.path.realpath(__file__))
--        return mydir + '/' + path
-+    return path
- 
- 
- def get_recursive_file_list_sorted(path):
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f674a6288b4d..6c5b9544f868 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -746,7 +746,6 @@ with pkgs;
 
   singularity-tools = callPackage ../build-support/singularity-tools { };
 
-
   srcOnly = callPackage ../build-support/src-only { };
 
   substitute = callPackage ../build-support/substitute/substitute.nix { };
@@ -1766,8 +1765,6 @@ with pkgs;
 
   blocksat-cli = with python3Packages; toPythonApplication blocksat-cli;
 
-  botamusique = callPackage ../tools/audio/botamusique { };
-
   bucklespring = bucklespring-x11;
   bucklespring-libinput = callPackage ../applications/audio/bucklespring { };
   bucklespring-x11 = callPackage ../applications/audio/bucklespring { legacy = true; };
@@ -4572,7 +4569,6 @@ with pkgs;
     apps = lib.importJSON ../servers/nextcloud/packages/30.json;
   };
 
-
   nextcloud-client = qt6Packages.callPackage ../applications/networking/nextcloud-client { };
 
   nextcloud-news-updater = callPackage ../servers/nextcloud/news-updater.nix { };
@@ -4600,7 +4596,6 @@ with pkgs;
 
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
-
   mkgmap = callPackage ../applications/misc/mkgmap { };
 
   mkgmap-splitter = callPackage ../applications/misc/mkgmap/splitter { };
@@ -8648,7 +8643,6 @@ with pkgs;
     inherit (__splicedPackages.haskellPackages) ShellCheck;
   };
 
-
   # Minimal shellcheck executable for package checks.
   # Use shellcheck which does not include docs, as
   # pandoc takes long to build and documentation isn't needed for just running the cli
@@ -9578,7 +9572,6 @@ with pkgs;
 
   gtk4 = callPackage ../development/libraries/gtk/4.x.nix { };
 
-
   # On darwin gtk uses cocoa by default instead of x11.
   gtk3-x11 = gtk3.override {
     cairo = cairo.override { x11Support = true; };
@@ -11391,7 +11384,6 @@ with pkgs;
     jdk = jdk8;
   };
 
-
   ### DEVELOPMENT / LIBRARIES / JAVASCRIPT
 
   ### DEVELOPMENT / BOWER MODULES (JAVASCRIPT)
@@ -13743,7 +13735,6 @@ with pkgs;
   docker-compose = callPackage ../applications/virtualization/docker/compose.nix { };
   docker-sbom = callPackage ../applications/virtualization/docker/sbom.nix { };
 
-
   drawio = callPackage ../applications/graphics/drawio {
     inherit (darwin) autoSignDarwinBinariesHook;
   };
@@ -15278,7 +15269,6 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-
   notmuch-mutt = callPackage ../applications/networking/mailreaders/notmuch/mutt.nix { };
 
   muchsync = callPackage ../applications/networking/mailreaders/notmuch/muchsync.nix { };
@@ -17453,7 +17443,6 @@ with pkgs;
   xonotic-glx-unwrapped = xonotic-glx.xonotic-unwrapped;
   xonotic-dedicated-unwrapped = xonotic-dedicated.xonotic-unwrapped;
 
-
   xpilot-ng = callPackage ../games/xpilot { };
   bloodspilot-server = callPackage ../games/xpilot/bloodspilot-server.nix { };
   bloodspilot-client = callPackage ../games/xpilot/bloodspilot-client.nix { };
@@ -17991,7 +17980,6 @@ with pkgs;
     gmp-static = gmp.override { withStatic = true; };
   };
 
-
   inherit (callPackages ../applications/science/logic/z3 { python = python3; })
     z3_4_12
     z3_4_11
@@ -19000,7 +18988,6 @@ with pkgs;
     branch = "development";
   };
 
-
   discord-screenaudio = qt6Packages.callPackage ../applications/networking/instant-messengers/discord-screenaudio { };
 
   discordo = callPackage ../applications/networking/discordo/default.nix { };
