From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] kdePackages.signon-ui: init at 0.17-unstable-2024-10-16
Date: Thu, 19 Sep 2024 13:10:21 +0000
Message-ID: <343023.patch.d376711109de@nixpkgs.nixlore.dev>
In-Reply-To: <343023@nixpkgs.nixlore.dev>
References: <343023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343023/commits/d376711109deb5a2ea959555b5667f8a3788ed2f
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                       |  1 +
 pkgs/kde/third-party/signon-ui/default.nix | 48 ++++++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/kde/third-party/signon-ui/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 71850941d981..16538ffd0aad 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -80,6 +80,7 @@
       krohnkite = self.callPackage ./third-party/krohnkite {};
       kzones = self.callPackage ./third-party/kzones {};
       signon-plugin-oauth2 = self.callPackage ./third-party/signon-plugin-oauth2 {};
+      signon-ui = self.callPackage ./third-party/signon-ui {};
     }
   );
 in
diff --git a/pkgs/kde/third-party/signon-ui/default.nix b/pkgs/kde/third-party/signon-ui/default.nix
new file mode 100644
index 000000000000..2d0f2de24523
--- /dev/null
+++ b/pkgs/kde/third-party/signon-ui/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  qmake,
+  qtbase,
+  qtdeclarative,
+  qtwebengine,
+  wrapQtAppsHook,
+  signond,
+  pkg-config,
+  libnotify,
+  accounts-qt,
+}:
+
+stdenv.mkDerivation {
+  pname = "signon-ui";
+  version = "0.17-unstable-2024-10-16";
+
+  src = fetchFromGitLab {
+    owner = "accounts-sso";
+    repo = "signon-ui";
+    rev = "eef943f0edf3beee8ecb85d4a9dae3656002fc24";
+    hash = "sha256-L37nypdrfg3ZGZE4uGtFoJlzNbFgTVgA36zCgzvzk6E=";
+  };
+
+  nativeBuildInputs = [
+    qmake
+    wrapQtAppsHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    qtbase
+    qtdeclarative
+    qtwebengine
+    signond
+    libnotify
+    accounts-qt
+  ];
+
+  meta = {
+    homepage = "https://gitlab.com/accounts-sso/signon-ui";
+    description = "UI component responsible for handling the user interactions which can happen during the login process of an online account";
+    maintainers = with lib.maintainers; [ marie ];
+    platforms = lib.platforms.linux;
+  };
+}
