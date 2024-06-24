From: "pcboy" <david.hagege@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oscar: init at 1.5.3
Date: Mon, 24 Jun 2024 10:22:23 +0000
Message-ID: <322144.patch.4bc725083b45@nixpkgs.nixlore.dev>
In-Reply-To: <322144@nixpkgs.nixlore.dev>
References: <322144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322144/commits/4bc725083b45874729b39f67d02a592e278d555c
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oscar/package.nix | 64 +++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/os/oscar/package.nix

diff --git a/pkgs/by-name/os/oscar/package.nix b/pkgs/by-name/os/oscar/package.nix
new file mode 100644
index 000000000000..bf7d3d35b027
--- /dev/null
+++ b/pkgs/by-name/os/oscar/package.nix
@@ -0,0 +1,64 @@
+{ stdenv
+, fetchFromGitLab
+, qt5
+, libGLU
+, bash
+, lib
+, ...
+}:
+stdenv.mkDerivation (final: {
+  pname = "oscar";
+  version = "1.5.3";
+
+  src = fetchFromGitLab {
+    owner = "pholy";
+    repo = "OSCAR-code";
+    rev = "${final.version}";
+    sha256 = "sha256-ukd2pni4qEwWxG4lr8KUliZO/R2eziTTuSvDo8uigxQ=";
+  };
+
+  buildInputs = with qt5;
+    [
+      qtbase
+      qttools
+      qtserialport
+      libGLU
+    ]
+    ++ lib.optionals stdenv.isLinux [ qtwayland ];
+
+  nativeBuildInputs = with qt5; [
+    wrapQtAppsHook
+  ];
+
+  postPatch =
+    let
+      lrelease = lib.getExe' (lib.getDev qt5.qttools) "lrelease";
+    in
+    ''
+      substituteInPlace oscar/oscar.pro --replace-fail '$$LRELEASE' '${lrelease}'
+      substituteInPlace oscar/oscar.pro --replace-fail /bin/bash '${lib.getExe bash}'
+    '';
+
+  buildPhase = ''
+    mkdir build
+    cd build
+    qmake ../OSCAR_QT.pro
+    make -j$NIX_BUILD_CORES
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin/
+    mkdir -p $out/shared/
+    cp -r oscar $out/shared/
+    makeWrapper $out/shared/oscar/OSCAR $out/bin/oscar
+  '';
+
+  meta = {
+    homepage = "https://www.sleepfiles.com/OSCAR/";
+    description = "The Open Source CPAP Analysis Reporter";
+    mainProgram = "oscar";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ pcboy ];
+    platforms = lib.platforms.unix;
+  };
+})
