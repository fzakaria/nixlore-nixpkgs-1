From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmg: init at 0.5.4
Date: Sat, 02 Dec 2023 09:06:55 +0000
Message-ID: <271617.patch.cf9619cb587a@nixpkgs.nixlore.dev>
In-Reply-To: <271617@nixpkgs.nixlore.dev>
References: <271617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271617/commits/cf9619cb587a3f3a8de0d9caa48d1b5a9267b73d
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmg/package.nix | 63 +++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/rm/rmg/package.nix

diff --git a/pkgs/by-name/rm/rmg/package.nix b/pkgs/by-name/rm/rmg/package.nix
new file mode 100644
index 000000000000..e1a251dae1d0
--- /dev/null
+++ b/pkgs/by-name/rm/rmg/package.nix
@@ -0,0 +1,63 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+
+, cmake
+, nasm
+, ninja
+, pkg-config
+, which
+
+, hidapi
+, libsamplerate
+, minizip
+, qt6
+, SDL2
+, speexdsp
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rmg";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "Rosalie241";
+    repo = "RMG";
+    rev = "v${version}";
+    hash = "sha256-SAQJKfYoouJ2DLVks6oXiyiOI2/kgmyaHqt/FRfqKjI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    nasm
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+    which
+  ];
+
+  buildInputs = [
+    hidapi
+    libsamplerate
+    minizip
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qtwayland
+    SDL2
+    speexdsp
+  ];
+
+  cmakeFlags = [
+    "-DNO_RUST=ON"
+    "-DPORTABLE_INSTALL=OFF"
+  ];
+
+  meta = with lib; {
+    description = "Rosalie's Mupen GUI";
+    homepage = "https://github.com/Rosalie241/RMG";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    mainProgram = "RMG";
+    maintainers = with maintainers; [ paveloom ];
+  };
+}
