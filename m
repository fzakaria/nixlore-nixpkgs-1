From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-runner: init at 3.0.4
Date: Sun, 13 Oct 2024 23:43:14 +0000
Message-ID: <348382.patch.5c10c263009e@nixpkgs.nixlore.dev>
In-Reply-To: <348382@nixpkgs.nixlore.dev>
References: <348382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348382/commits/5c10c263009e757a9e6aa56a5fa1b02f44398426
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-runner/package.nix | 53 ++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/je/jetbrains-runner/package.nix

diff --git a/pkgs/by-name/je/jetbrains-runner/package.nix b/pkgs/by-name/je/jetbrains-runner/package.nix
new file mode 100644
index 000000000000..364223be2926
--- /dev/null
+++ b/pkgs/by-name/je/jetbrains-runner/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  kdePackages,
+  nix-update-script,
+}:
+stdenv.mkDerivation rec {
+  pname = "jetbrains-runner";
+  version = "3.0.4";
+
+  src = fetchFromGitHub {
+    owner = "alex1701c";
+    repo = "JetBrainsRunner";
+    rev = version;
+    hash = "sha256-uLUtxKGXa8MjpdrT7X0EpRCWQTBYm8mt0NcyOLoGd5Y=";
+    fetchSubmodules = true;
+  };
+
+  dontWrapQtApps = true;
+
+  buildInputs = with kdePackages; [
+    ki18n
+    kservice
+    krunner
+    ktextwidgets
+    kio
+    kcmutils
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_TESTING=OFF"
+    "-DBUILD_WITH_QT6=ON"
+    "-DQT_MAJOR_VERSION=6"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Krunner Plugin which allows you to open your recent JetBrains projects";
+    homepage = "https://github.com/alex1701c/JetBrainsRunner";
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ js6pak ];
+    inherit (kdePackages.krunner.meta) platforms;
+  };
+}
