From: "EarthGman" <117403037+EarthGman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutentr: init at 0.3.3
Date: Sat, 29 Mar 2025 23:35:19 +0000
Message-ID: <394469.patch.7607b02a9529@nixpkgs.nixlore.dev>
In-Reply-To: <394469@nixpkgs.nixlore.dev>
References: <394469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394469/commits/7607b02a95290ada8f3c6466f6b6e60342c018bb
X-GitHub-Login: EarthGman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cutentr/package.nix | 70 +++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/cu/cutentr/package.nix

diff --git a/pkgs/by-name/cu/cutentr/package.nix b/pkgs/by-name/cu/cutentr/package.nix
new file mode 100644
index 000000000000..56c62150e0eb
--- /dev/null
+++ b/pkgs/by-name/cu/cutentr/package.nix
@@ -0,0 +1,70 @@
+{ stdenv
+, libsForQt5
+, fetchFromGitLab
+, makeDesktopItem
+, fetchurl
+, lib
+, ...
+}:
+
+let
+  pname = "cutentr";
+  version = "0.3.3";
+
+  icon = fetchurl {
+    url = "https://gitlab.com/BoltsJ/cuteNTR/-/raw/${version}/setup/gui/com.gitlab.BoltsJ.cuteNTR.svg";
+    hash = "sha256-bnSNJh13E2U11b+qW0SjfvZQ/VQi5Dbuz65g3svTgWo=";
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "cuteNTR";
+    desktopName = "cuteNTR";
+    icon = pname;
+    exec = pname;
+    categories = [ "Game" ];
+  };
+in
+
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitLab {
+    owner = "BoltsJ";
+    repo = "cuteNTR";
+    rev = "${version}";
+    hash = "sha256-KfnC9R38qSMhQDeaMBWm1HoO3Wzs5kyfPFwdMZCWw4E=";
+  };
+
+  nativeBuildInputs = with libsForQt5.qt5; [
+    wrapQtAppsHook
+  ];
+
+  buildInputs = with libsForQt5.qt5; [
+    qtbase
+  ];
+
+  buildPhase = ''
+    qmake
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r cutentr $out/bin
+
+    install -m 444 -D "${desktopItem}/share/applications/"* \
+      -t $out/share/applications/
+
+    mkdir -p $out/share/icons/hicolor/"512"x"512"/apps
+    cp ${icon} $out/share/icons/hicolor/"512"x"512"/apps/${pname}.svg
+  '';
+
+  meta = with lib; {
+    description = "A 3DS streaming client for Linux";
+    homepage = "https://gitlab.com/BoltsJ/cuteNTR";
+    license = licenses.gpl3Only;
+    mainProgram = "cutentr";
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ maintainers.EarthGman ];
+  };
+}
