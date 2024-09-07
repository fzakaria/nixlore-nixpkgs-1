From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] lomiri.lomiri-system-settings-online-accounts: init at 0.12
Date: Sat, 07 Sep 2024 22:01:41 +0000
Message-ID: <340391.patch.f665eb464c98@nixpkgs.nixlore.dev>
In-Reply-To: <340391@nixpkgs.nixlore.dev>
References: <340391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340391/commits/f665eb464c98af0fd227aff0085a65ed714c91bf
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...lomiri-system-settings-online-accounts.nix | 87 +++++++++++++++++++
 pkgs/desktops/lomiri/default.nix              |  3 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/applications/lomiri-system-settings/plugins/lomiri-system-settings-online-accounts.nix

diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/plugins/lomiri-system-settings-online-accounts.nix b/pkgs/desktops/lomiri/applications/lomiri-system-settings/plugins/lomiri-system-settings-online-accounts.nix
new file mode 100644
index 000000000000..d44e27b5bdc2
--- /dev/null
+++ b/pkgs/desktops/lomiri/applications/lomiri-system-settings/plugins/lomiri-system-settings-online-accounts.nix
@@ -0,0 +1,87 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  fetchpatch,
+  gitUpdater,
+  accounts-qt,
+  lomiri-online-accounts-unwrapped,
+  lomiri-online-accounts-plugins,
+  lomiri-system-settings-unwrapped,
+  pkg-config,
+  qmake,
+  qtdeclarative,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lomiri-system-settings-online-accounts";
+  version = "0.12";
+
+  src = fetchFromGitLab {
+    owner = "ubports";
+    repo = "development/core/lomiri-system-settings-online-accounts";
+    rev = finalAttrs.version;
+    hash = "sha256-HXu4xIiF1GAVNf7j0+3J9b8xKcQoZvTAZoDZ9BP7UX0=";
+  };
+
+  patches = [
+    # Remove when version > 0.12
+    (fetchpatch {
+      name = "0001-lomiri-system-settings-online-accounts-Fix-LOA-porting-mistake.patch";
+      url = "https://gitlab.com/ubports/development/core/lomiri-system-settings-online-accounts/-/commit/0619fa9d81c244d69744aff3cd96eda16da8fe7d.patch";
+      hash = "sha256-/s9F+fnbGqlCKeFSIZtqeHjx3PN2XMbCLNnJIH2nSck=";
+    })
+  ];
+
+  postPatch =
+    # Get rid of harmless warning
+    ''
+      substituteInPlace po/po.pro \
+        --replace-fail 'message("")' 'message(" ")'
+    ''
+    + ''
+      substituteInPlace common-project-config.pri \
+        --replace-fail '--define-variable=prefix=''$''${INSTALL_PREFIX}' '--define-variable=prefix=''$''${INSTALL_PREFIX} --define-variable=libdir=''$''${INSTALL_PREFIX}/lib'
+    ''
+    # LOA expects "lomiri-system-settings"
+    + ''
+      substituteInPlace system-settings-plugin/ProviderPluginList.qml \
+        --replace-fail 'applicationId: "system-settings"' 'applicationId: "lomiri-system-settings"'
+    '';
+
+  nativeBuildInputs = [
+    pkg-config
+    qmake
+  ];
+
+  buildInputs = [
+    accounts-qt
+    lomiri-system-settings-unwrapped
+    qtdeclarative
+  ];
+
+  propagatedBuildInputs = [
+    lomiri-online-accounts-unwrapped
+  ];
+
+  dontWrapQtApps = true;
+
+  postConfigure = ''
+    make qmake_all
+  '';
+
+  passthru = {
+    # Is this the correct "spot" to propagate this? Needed because LOA usage calls accountsservice, which needs to find LOA-plugins in XDG_DATA_DIRS
+    extraSearchPrefixes = [ lomiri-online-accounts-plugins ];
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
+    description = "Online accounts management plugin for Lomiri system settings";
+    homepage = "https://gitlab.com/ubports/development/core/lomiri-system-settings-online-accounts";
+    changelog = "https://gitlab.com/ubports/development/core/lomiri-system-settings-online-accounts/-/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    maintainers = lib.teams.lomiri.members;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 5b3183cee42f..e27259702a18 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -69,6 +69,9 @@ let
       lomiri-gallery-app = callPackage ./applications/lomiri-gallery-app { };
       lomiri-mediaplayer-app = callPackage ./applications/lomiri-mediaplayer-app { };
       lomiri-music-app = callPackage ./applications/lomiri-music-app { };
+      lomiri-system-settings-online-accounts =
+        callPackage ./applications/lomiri-system-settings/plugins/lomiri-system-settings-online-accounts.nix
+          { };
       lomiri-system-settings-unwrapped = callPackage ./applications/lomiri-system-settings { };
       lomiri-system-settings = callPackage ./applications/lomiri-system-settings/wrapper.nix { };
       lomiri-terminal-app = callPackage ./applications/lomiri-terminal-app { };
