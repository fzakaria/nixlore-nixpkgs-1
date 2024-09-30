From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] project-lemonlime: init at 0.3.5
Date: Mon, 30 Sep 2024 04:49:54 +0000
Message-ID: <345422.patch.9105b5bc78b1@nixpkgs.nixlore.dev>
In-Reply-To: <345422@nixpkgs.nixlore.dev>
References: <345422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345422/commits/9105b5bc78b114e46b928c3800ba8cee409aad8b
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/project-lemonlime/package.nix | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/pr/project-lemonlime/package.nix

diff --git a/pkgs/by-name/pr/project-lemonlime/package.nix b/pkgs/by-name/pr/project-lemonlime/package.nix
new file mode 100644
index 000000000000..c49682b64116
--- /dev/null
+++ b/pkgs/by-name/pr/project-lemonlime/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "project-lemonlime";
+  version = "0.3.5";
+
+  src = fetchFromGitHub {
+    owner = "Project-LemonLime";
+    repo = "Project_LemonLime";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-h/aE1+ED+RkXqFcsb23rboA+Dd7kiom3XiIRqb4oYkQ=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "LEMON_QT6" true)
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qttools
+    qt6.qtwayland
+  ];
+
+  meta = {
+    description = "Lightweight evaluation system based on Lemon + LemonPlus for OI competitions";
+    homepage = "https://github.com/Project-LemonLime/Project_LemonLime";
+    changelog = "https://github.com/Project-LemonLime/Project_LemonLime/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      sigmanificient
+      bot-wxt1221
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "lemon";
+  };
+})
