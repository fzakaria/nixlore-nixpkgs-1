From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psfeditor: init at 0-unstable-2025-04-07
Date: Mon, 07 Apr 2025 18:49:18 +0000
Message-ID: <396886.patch.b3be5ac79d4e@nixpkgs.nixlore.dev>
In-Reply-To: <396886@nixpkgs.nixlore.dev>
References: <396886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396886/commits/b3be5ac79d4e2459f19b88fe2c35caceb972abf0
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psfeditor/package.nix | 50 +++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ps/psfeditor/package.nix

diff --git a/pkgs/by-name/ps/psfeditor/package.nix b/pkgs/by-name/ps/psfeditor/package.nix
new file mode 100644
index 000000000000..9bf41a721608
--- /dev/null
+++ b/pkgs/by-name/ps/psfeditor/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  qt5,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "psfeditor";
+  version = "0-unstable-2025-04-07";
+
+  src = fetchFromGitHub {
+    owner = "ideras";
+    repo = "PSFEditor";
+    rev = "1942494a110b100e7609c10e0e3c2a7258cd20d4";
+    hash = "sha256-+A0XHwQ0yjTaj4ua0Y6OnsIYkaRD3dj/NonJnusykao=";
+  };
+
+  buildInputs = [
+    qt5.qtbase
+  ];
+
+  nativeBuildInputs = with qt5; [
+    qmake
+    wrapQtAppsHook
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d $out/bin
+    install ./PSFEditor $out/bin/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "PC Screen font editor";
+    homepage = "https://github.com/ideras/PSFEditor";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      kachick
+    ];
+    mainProgram = "PSFEditor";
+    platforms = lib.platforms.linux;
+  };
+}
