From: "JohnyLPM" <johnyparreirinhamarques@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] supergfxctl-plasmoid: init at 2.0.0
Date: Mon, 27 May 2024 21:51:45 +0000
Message-ID: <315196.patch.dbf9e0cdeb5c@nixpkgs.nixlore.dev>
In-Reply-To: <315196@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196/commits/dbf9e0cdeb5c94805158c0d0ac1bdb33eaa2ac2a
X-GitHub-Login: Johny-LPM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/supergfxctl-plasmoid/default.nix     | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/applications/misc/supergfxctl-plasmoid/default.nix

diff --git a/pkgs/applications/misc/supergfxctl-plasmoid/default.nix b/pkgs/applications/misc/supergfxctl-plasmoid/default.nix
new file mode 100644
index 000000000000..859a2414f358
--- /dev/null
+++ b/pkgs/applications/misc/supergfxctl-plasmoid/default.nix
@@ -0,0 +1,56 @@
+{ lib,
+  stdenv, 
+  fetchFromGitLab, 
+  cmake, 
+  gcc, 
+  hicolor-icon-theme, 
+  kdePackages 
+}:
+
+stdenv.mkDerivation rec {
+  pname = "supergfxctl-plasmoid";
+  version = "2.0.0";
+  
+  src = fetchFromGitLab {
+    owner = "jhyub";
+    repo = pname;
+    rev = "v2.0.0";
+    sha256 = "1c9s3mab6p8bbanc1b5ypb5rjl5n9ma32814ra1amdpxa1n6cwwv";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    gcc	
+  ];
+
+  buildInputs = [ 
+    hicolor-icon-theme
+    kdePackages.wrapQtAppsHook 
+    kdePackages.kcoreaddons
+    kdePackages.kconfig
+    kdePackages.ki18n
+    kdePackages.kirigami
+    kdePackages.ksvg
+    kdePackages.libplasma
+    kdePackages.full
+    kdePackages.frameworkintegration 
+  ];
+
+  buildPhase = ''
+    cmake -DBUILD_WITH_QT6=ON ..
+    make
+  '';
+
+  meta = with lib; {
+    description = "KDE Plasma plasmoid for supergfxctl";
+    longDescription = ''
+      KDE Plasma plasmoid for supergfxctl
+      Built as a C++/QML Plasmoid
+    '';
+    mainProgram = "supergfxctl-plasmoid";
+    license = licenses.mpl20;
+    homepage = "https://gitlab.com/Jhyub/supergfxctl-plasmoid";
+    maintainers = with maintainers; [ johnylpm ];
+  };
+}
