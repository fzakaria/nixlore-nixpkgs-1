From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] project-lemonlime: init at 0.3.5
Date: Thu, 25 Jul 2024 13:30:49 +0000
Message-ID: <329904.patch.e860604f344f@nixpkgs.nixlore.dev>
In-Reply-To: <329904@nixpkgs.nixlore.dev>
References: <329904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329904/commits/e860604f344f62961d84b67854fb49289746be0b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/project-lemonlime/package.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/pr/project-lemonlime/package.nix

diff --git a/pkgs/by-name/pr/project-lemonlime/package.nix b/pkgs/by-name/pr/project-lemonlime/package.nix
new file mode 100644
index 000000000000..7e876967d6b7
--- /dev/null
+++ b/pkgs/by-name/pr/project-lemonlime/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libsForQt5,
+  qt5,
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
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qt5.qttools
+  ];
+
+  meta = {
+    description = "Lightweight evaluation system based on Lemon + LemonPlus for OI competitions";
+    homepage = "https://github.com/Project-LemonLime/Project_LemonLime";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    platforms = lib.platforms.unix;
+    broken = stdenv.isDarwin;
+  };
+})
