From: "EarthGman" <117403037+EarthGman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutentr: init at 0.3.3
Date: Sat, 29 Mar 2025 23:50:54 +0000
Message-ID: <394476.patch.7324d72a73ae@nixpkgs.nixlore.dev>
In-Reply-To: <394476@nixpkgs.nixlore.dev>
References: <394476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394476/commits/7324d72a73aefd8588096bdaf1871430a0a01e5d
X-GitHub-Login: EarthGman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cutentr/package.nix | 66 +++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/cu/cutentr/package.nix

diff --git a/pkgs/by-name/cu/cutentr/package.nix b/pkgs/by-name/cu/cutentr/package.nix
new file mode 100644
index 000000000000..bea06e6c05e3
--- /dev/null
+++ b/pkgs/by-name/cu/cutentr/package.nix
@@ -0,0 +1,66 @@
+{
+  stdenv,
+  libsForQt5,
+  fetchFromGitLab,
+  makeDesktopItem,
+  lib,
+  copyDesktopItems,
+}:
+
+let
+  version = "0.3.3";
+in
+
+stdenv.mkDerivation {
+  pname = "cutentr";
+  inherit version;
+
+  src = fetchFromGitLab {
+    owner = "BoltsJ";
+    repo = "cuteNTR";
+    tag = version;
+    hash = "sha256-KfnC9R38qSMhQDeaMBWm1HoO3Wzs5kyfPFwdMZCWw4E=";
+  };
+
+  desktopItems = lib.singleton (makeDesktopItem {
+    name = "cuteNTR";
+    desktopName = "cuteNTR";
+    icon = "cutentr";
+    exec = "cutentr";
+    categories = [ "Game" ];
+  });
+
+  nativeBuildInputs = [
+    libsForQt5.wrapQtAppsHook
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    qmake
+    make
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp -r cutentr $out/bin
+
+    install -m 444 -D setup/gui/com.gitlab.BoltsJ.cuteNTR.svg $out/share/icons/hicolor/scalable/apps/cutentr.svg
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A 3DS streaming client for Linux";
+    homepage = "https://gitlab.com/BoltsJ/cuteNTR";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "cutentr";
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ lib.maintainers.EarthGman ];
+  };
+}
