From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencloud-desktop-shell-integration-dolphin: init at 1.0.0
Date: Wed, 07 May 2025 10:52:41 +0000
Message-ID: <404890.patch.b6a57d861fbf@nixpkgs.nixlore.dev>
In-Reply-To: <404890@nixpkgs.nixlore.dev>
References: <404890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404890/commits/b6a57d861fbfdcfbf24323259a707e20fd415f42
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/op/opencloud-desktop-shell-integration-dolphin/package.nix

diff --git a/pkgs/by-name/op/opencloud-desktop-shell-integration-dolphin/package.nix b/pkgs/by-name/op/opencloud-desktop-shell-integration-dolphin/package.nix
new file mode 100644
index 000000000000..d8c3f666c639
--- /dev/null
+++ b/pkgs/by-name/op/opencloud-desktop-shell-integration-dolphin/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  kdePackages,
+  opencloud-desktop-shell-integration-resources,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "opencloud-desktop-shell-integration-dolphin";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "opencloud-eu";
+    repo = "desktop-shell-integration-dolphin";
+    tag = "v${version}";
+    hash = "sha256-+Bu/kN4RvR/inWQHYcfWOF6BWHTFm5jlea/QeT4NhFQ=";
+  };
+
+  buildInputs = [
+    qt6.qtbase
+    kdePackages.extra-cmake-modules
+    kdePackages.kbookmarks
+    kdePackages.kcoreaddons
+    kdePackages.kio
+    opencloud-desktop-shell-integration-resources
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  dontWrapQtApps = true;
+
+  meta = {
+    description = "This is the OpenCloud Desktop shell integration for the great KDE Dolphin in KDE Frameworks 6";
+    homepage = "https://github.com/opencloud-eu/desktop-shell-integration-dolphin";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ k900 ];
+    mainProgram = "opencloud-desktop-shell-integration-dolphin";
+    platforms = lib.platforms.all;
+  };
+}
