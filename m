From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] kdePackages.signon-plugin-oauth2: init at 0.25-unstable-2023-11-24
Date: Thu, 19 Sep 2024 13:10:16 +0000
Message-ID: <343023.patch.b6136d2be15c@nixpkgs.nixlore.dev>
In-Reply-To: <343023@nixpkgs.nixlore.dev>
References: <343023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343023/commits/b6136d2be15cbc63c75f5aa3783d06e36d8fd86b
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                          |  1 +
 .../signon-plugin-oauth2/default.nix          | 50 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/kde/third-party/signon-plugin-oauth2/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 8019e64ea588..71850941d981 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -79,6 +79,7 @@
       karousel = self.callPackage ./third-party/karousel {};
       krohnkite = self.callPackage ./third-party/krohnkite {};
       kzones = self.callPackage ./third-party/kzones {};
+      signon-plugin-oauth2 = self.callPackage ./third-party/signon-plugin-oauth2 {};
     }
   );
 in
diff --git a/pkgs/kde/third-party/signon-plugin-oauth2/default.nix b/pkgs/kde/third-party/signon-plugin-oauth2/default.nix
new file mode 100644
index 000000000000..0f92a0765bed
--- /dev/null
+++ b/pkgs/kde/third-party/signon-plugin-oauth2/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  qtbase,
+  signond,
+  wrapQtAppsHook,
+  pkg-config,
+  qmake,
+}:
+
+stdenv.mkDerivation {
+  pname = "signon-plugin-oauth2";
+  version = "0.25-unstable-2023-11-24";
+
+  src = fetchFromGitLab {
+    owner = "accounts-sso";
+    repo = "signon-plugin-oauth2";
+    # See MR: https://gitlab.com/accounts-sso/signon-plugin-oauth2/-/merge_requests/28
+    rev = "fab698862466994a8fdc9aa335c87b4f05430ce6";
+    hash = "sha256-KCBLaqQdBkb6KfVKMmFSLOiXx3rUiEmK41Bc3mi86Ls=";
+  };
+
+  postPatch = ''
+    echo 'INSTALLS =' >>tests/tests.pro
+    echo 'INSTALLS =' >>example/example.pro
+  '';
+
+  buildInputs = [
+    qtbase
+    signond
+  ];
+
+  nativeBuildInputs = [
+    wrapQtAppsHook
+    pkg-config
+    qmake
+  ];
+
+  qmakeFlags = [
+    "SIGNON_PLUGINS_DIR=${placeholder "out"}/lib/signond"
+  ];
+
+  meta = {
+    homepage = "https://gitlab.com/accounts-sso/signon-plugin-oauth2";
+    description = "Signond plugin which handles OAuth authentication";
+    maintainers = with lib.maintainers; [ marie ];
+    platforms = lib.platforms.linux;
+  };
+}
