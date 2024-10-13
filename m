From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krunner-vscodeprojects: init at 2.0.2
Date: Sun, 13 Oct 2024 23:49:52 +0000
Message-ID: <348384.patch.b4c2d79e0db9@nixpkgs.nixlore.dev>
In-Reply-To: <348384@nixpkgs.nixlore.dev>
References: <348384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348384/commits/b4c2d79e0db945cc158aada42b0a3fcb9b9f629d
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kr/krunner-vscodeprojects/package.nix     | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/kr/krunner-vscodeprojects/package.nix

diff --git a/pkgs/by-name/kr/krunner-vscodeprojects/package.nix b/pkgs/by-name/kr/krunner-vscodeprojects/package.nix
new file mode 100644
index 000000000000..07316f77b59e
--- /dev/null
+++ b/pkgs/by-name/kr/krunner-vscodeprojects/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  kdePackages,
+  nix-update-script,
+}:
+stdenv.mkDerivation rec {
+  pname = "krunner-vscodeprojects";
+  version = "2.0.2";
+
+  src = fetchFromGitHub {
+    owner = "alex1701c";
+    repo = "krunner-vscodeprojects";
+    rev = version;
+    hash = "sha256-a24MFSXYFR4VVUVMOAY0n0sKqY0L9lUhnpgSeDFtceI=";
+  };
+
+  dontWrapQtApps = true;
+
+  buildInputs = with kdePackages; [
+    ki18n
+    krunner
+    kconfig
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_WITH_QT6=ON"
+    "-DQT_MAJOR_VERSION=6"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Krunner Plugin which allows you to open your VSCode Project Manager projects";
+    homepage = "https://github.com/alex1701c/krunner-vscodeprojects";
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ js6pak ];
+    inherit (kdePackages.krunner.meta) platforms;
+  };
+}
