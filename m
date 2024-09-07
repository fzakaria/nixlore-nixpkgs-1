From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] lomiri.lomiri-online-accounts-plugins: init at 0.21
Date: Sat, 07 Sep 2024 22:01:40 +0000
Message-ID: <340391.patch.a9b504546d9b@nixpkgs.nixlore.dev>
In-Reply-To: <340391@nixpkgs.nixlore.dev>
References: <340391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340391/commits/a9b504546d9b93a3d3e6630dc790a799bc7e7de4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |  1 +
 .../default.nix                               | 84 +++++++++++++++++++
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/qml/lomiri-online-accounts-plugins/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index a485dfc07d50..5b3183cee42f 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -88,6 +88,7 @@ let
 
       #### QML / QML-related
       lomiri-notifications = callPackage ./qml/lomiri-notifications { };
+      lomiri-online-accounts-plugins = callPackage ./qml/lomiri-online-accounts-plugins { };
       lomiri-push-qml = callPackage ./qml/lomiri-push-qml { };
       lomiri-settings-components = callPackage ./qml/lomiri-settings-components { };
       qqc2-suru-style = callPackage ./qml/qqc2-suru-style { };
diff --git a/pkgs/desktops/lomiri/qml/lomiri-online-accounts-plugins/default.nix b/pkgs/desktops/lomiri/qml/lomiri-online-accounts-plugins/default.nix
new file mode 100644
index 000000000000..0c183897cba9
--- /dev/null
+++ b/pkgs/desktops/lomiri/qml/lomiri-online-accounts-plugins/default.nix
@@ -0,0 +1,84 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gitUpdater,
+  autoreconfHook,
+  gobject-introspection,
+  libaccounts-glib,
+  libsignon-glib,
+  libxml2,
+  lomiri-online-accounts-unwrapped,
+  pkg-config,
+  python3,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lomiri-online-accounts-plugins";
+  version = "0.21";
+
+  src = fetchFromGitLab {
+    owner = "ubports";
+    repo = "development/core/lomiri-online-accounts-plugins";
+    rev = finalAttrs.version;
+    hash = "sha256-9Ngwfy+GCxmtCv4eMdYLWjmbOSbKAtZ3WghX0MV2oIE=";
+  };
+
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail \
+        '$PKG_CONFIG --variable plugin_qml_dir --define-variable=prefix=$real_prefix LomiriOnlineAccountsPlugin' \
+        '$PKG_CONFIG --variable plugin_qml_dir --define-variable=datadir=$real_prefix/share LomiriOnlineAccountsPlugin'
+
+    substituteInPlace tools/lomiri-account-console \
+      --replace-fail 'see /usr/share' "see $out/share"
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gobject-introspection
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    libaccounts-glib
+    libsignon-glib
+    lomiri-online-accounts-unwrapped
+    (python3.withPackages (
+      ps: with ps; [
+        pygobject3
+        (toPythonModule libaccounts-glib.py)
+      ]
+    ))
+  ];
+
+  nativeCheckInputs = [
+    libxml2 # xmllint
+  ];
+
+  configureFlags = [
+    (lib.strings.enableFeature true "qml-plugins")
+    (lib.strings.enableFeature finalAttrs.finalPackage.doCheck "tests")
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
+    description = "Account configuration plugins for the credentials configuration panel";
+    homepage = "https://gitlab.com/ubports/development/core/lomiri-online-accounts-plugins";
+    changelog = "https://gitlab.com/ubports/development/core/lomiri-online-accounts-plugins/-/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.gpl2Plus;
+    maintainers = lib.teams.lomiri.members;
+    platforms = lib.platforms.linux;
+  };
+})
