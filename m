From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] fixup! ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Fri, 24 May 2024 10:20:37 +0000
Message-ID: <314248.patch.5566c5f66615@nixpkgs.nixlore.dev>
In-Reply-To: <314248@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248/commits/5566c5f66615af6e349acf159f49ff9506cd5bba
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mo/mozc/ibus-setup-mozc-jp.desktop        |   7 ++
 pkgs/by-name/mo/mozc/package.nix              | 110 ++++++++++++++++++
 .../ibus-engines/ibus-mozc/default.nix        | 110 ------------------
 .../ibus-mozc/ibus-setup-mozc-jp.desktop      |   7 --
 pkgs/top-level/all-packages.nix               |   4 +-
 5 files changed, 119 insertions(+), 119 deletions(-)
 create mode 100644 pkgs/by-name/mo/mozc/ibus-setup-mozc-jp.desktop
 create mode 100644 pkgs/by-name/mo/mozc/package.nix
 delete mode 100644 pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix
 delete mode 100644 pkgs/tools/inputmethods/ibus-engines/ibus-mozc/ibus-setup-mozc-jp.desktop

diff --git a/pkgs/by-name/mo/mozc/ibus-setup-mozc-jp.desktop b/pkgs/by-name/mo/mozc/ibus-setup-mozc-jp.desktop
new file mode 100644
index 000000000000..fd12e537a676
--- /dev/null
+++ b/pkgs/by-name/mo/mozc/ibus-setup-mozc-jp.desktop
@@ -0,0 +1,7 @@
+[Desktop Entry]
+Name=Mozc Setup
+Exec=@mozc@/lib/mozc/mozc_tool --mode=config_dialog
+Type=Application
+StartupNotify=true
+NoDisplay=true
+X-Desktop-File-Install-Version=0.27
diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
new file mode 100644
index 000000000000..b374329d23ff
--- /dev/null
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  buildBazelPackage,
+  fetchFromGitHub,
+  qt6,
+  pkg-config,
+  bazel,
+  ibus,
+  unzip,
+  xdg-utils,
+  jp-zip-codes,
+  dictionaries ? [ ],
+  merge-ut-dictionaries,
+}:
+
+let
+  ut-dictionary = merge-ut-dictionaries.override { inherit dictionaries; };
+in
+buildBazelPackage rec {
+  pname = "ibus-mozc";
+  version = "2.30.5544.102";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "mozc";
+    rev = version;
+    hash = "sha256-w0bjoMmq8gL7DSehEG7cKqp5e4kNOXnCYLW31Zl9FRs=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    pkg-config
+    unzip
+  ];
+
+  buildInputs = [
+    ibus
+    qt6.qtbase
+  ];
+
+  dontAddBazelOpts = true;
+  removeRulesCC = false;
+
+  inherit bazel;
+
+  fetchAttrs = {
+    sha256 = "sha256-+N7AhSemcfhq6j0IUeWZ0DyVvr1l5FbAkB+kahTy3pM=";
+
+    # remove references of buildInputs and zip code files
+    preInstall = ''
+      rm -rv $bazelOut/external/{ibus,qt_linux,zip_code_*}
+    '';
+  };
+
+  bazelFlags = [
+    "--config"
+    "oss_linux"
+    "--compilation_mode"
+    "opt"
+  ];
+
+  bazelTargets = [ "package" ];
+
+  postPatch = ''
+    substituteInPlace src/config.bzl \
+      --replace-fail "/usr/bin/xdg-open" "${xdg-utils}/bin/xdg-open" \
+      --replace-fail "/usr" "$out"
+    substituteInPlace src/WORKSPACE.bazel \
+      --replace-fail "https://www.post.japanpost.jp/zipcode/dl/kogaki/zip/ken_all.zip" "file://${jp-zip-codes}/ken_all.zip" \
+      --replace-fail "https://www.post.japanpost.jp/zipcode/dl/jigyosyo/zip/jigyosyo.zip" "file://${jp-zip-codes}/jigyosyo.zip"
+  '';
+
+  preConfigure =
+    ''
+      cd src
+    ''
+    + lib.optionalString (dictionaries != [ ]) ''
+      cat ${ut-dictionary}/mozcdic-ut.txt >> data/dictionary_oss/dictionary00.txt
+    '';
+
+  buildAttrs.installPhase = ''
+    runHook preInstall
+
+    unzip bazel-bin/unix/mozc.zip -x "tmp/*" -d /
+
+    # create a desktop file for gnome-control-center
+    # copied from ubuntu
+    mkdir -p $out/share/applications
+    cp ${./ibus-setup-mozc-jp.desktop} $out/share/applications/ibus-setup-mozc-jp.desktop
+    substituteInPlace $out/share/applications/ibus-setup-mozc-jp.desktop \
+      --replace-fail "@mozc@" "$out"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    isIbusEngine = true;
+    description = "Japanese input method from Google";
+    mainProgram = "mozc_emacs_helper";
+    homepage = "https://github.com/google/mozc";
+    license = licenses.free;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      gebner
+      ericsagnes
+      pineapplehunter
+    ];
+  };
+}
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix
deleted file mode 100644
index b374329d23ff..000000000000
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{
-  lib,
-  buildBazelPackage,
-  fetchFromGitHub,
-  qt6,
-  pkg-config,
-  bazel,
-  ibus,
-  unzip,
-  xdg-utils,
-  jp-zip-codes,
-  dictionaries ? [ ],
-  merge-ut-dictionaries,
-}:
-
-let
-  ut-dictionary = merge-ut-dictionaries.override { inherit dictionaries; };
-in
-buildBazelPackage rec {
-  pname = "ibus-mozc";
-  version = "2.30.5544.102";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "mozc";
-    rev = version;
-    hash = "sha256-w0bjoMmq8gL7DSehEG7cKqp5e4kNOXnCYLW31Zl9FRs=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    qt6.wrapQtAppsHook
-    pkg-config
-    unzip
-  ];
-
-  buildInputs = [
-    ibus
-    qt6.qtbase
-  ];
-
-  dontAddBazelOpts = true;
-  removeRulesCC = false;
-
-  inherit bazel;
-
-  fetchAttrs = {
-    sha256 = "sha256-+N7AhSemcfhq6j0IUeWZ0DyVvr1l5FbAkB+kahTy3pM=";
-
-    # remove references of buildInputs and zip code files
-    preInstall = ''
-      rm -rv $bazelOut/external/{ibus,qt_linux,zip_code_*}
-    '';
-  };
-
-  bazelFlags = [
-    "--config"
-    "oss_linux"
-    "--compilation_mode"
-    "opt"
-  ];
-
-  bazelTargets = [ "package" ];
-
-  postPatch = ''
-    substituteInPlace src/config.bzl \
-      --replace-fail "/usr/bin/xdg-open" "${xdg-utils}/bin/xdg-open" \
-      --replace-fail "/usr" "$out"
-    substituteInPlace src/WORKSPACE.bazel \
-      --replace-fail "https://www.post.japanpost.jp/zipcode/dl/kogaki/zip/ken_all.zip" "file://${jp-zip-codes}/ken_all.zip" \
-      --replace-fail "https://www.post.japanpost.jp/zipcode/dl/jigyosyo/zip/jigyosyo.zip" "file://${jp-zip-codes}/jigyosyo.zip"
-  '';
-
-  preConfigure =
-    ''
-      cd src
-    ''
-    + lib.optionalString (dictionaries != [ ]) ''
-      cat ${ut-dictionary}/mozcdic-ut.txt >> data/dictionary_oss/dictionary00.txt
-    '';
-
-  buildAttrs.installPhase = ''
-    runHook preInstall
-
-    unzip bazel-bin/unix/mozc.zip -x "tmp/*" -d /
-
-    # create a desktop file for gnome-control-center
-    # copied from ubuntu
-    mkdir -p $out/share/applications
-    cp ${./ibus-setup-mozc-jp.desktop} $out/share/applications/ibus-setup-mozc-jp.desktop
-    substituteInPlace $out/share/applications/ibus-setup-mozc-jp.desktop \
-      --replace-fail "@mozc@" "$out"
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    isIbusEngine = true;
-    description = "Japanese input method from Google";
-    mainProgram = "mozc_emacs_helper";
-    homepage = "https://github.com/google/mozc";
-    license = licenses.free;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      gebner
-      ericsagnes
-      pineapplehunter
-    ];
-  };
-}
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/ibus-setup-mozc-jp.desktop b/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/ibus-setup-mozc-jp.desktop
deleted file mode 100644
index fd12e537a676..000000000000
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/ibus-setup-mozc-jp.desktop
+++ /dev/null
@@ -1,7 +0,0 @@
-[Desktop Entry]
-Name=Mozc Setup
-Exec=@mozc@/lib/mozc/mozc_tool --mode=config_dialog
-Type=Application
-StartupNotify=true
-NoDisplay=true
-X-Desktop-File-Install-Version=0.27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 372ec4fffdd3..f81f1ed394fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6690,9 +6690,9 @@ with pkgs;
 
     m17n = callPackage ../tools/inputmethods/ibus-engines/ibus-m17n { };
 
-    mozc = callPackage ../tools/inputmethods/ibus-engines/ibus-mozc { };
+    inherit mozc;
 
-    mozc-ut = callPackage ../tools/inputmethods/ibus-engines/ibus-mozc { dictionaries = [
+    mozc-ut = mozc.override { dictionaries = [
       mozcdic-ut-alt-cannadic
       mozcdic-ut-edict2
       mozcdic-ut-jawiki
