From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qhexedit2: init at 0.8.9
Date: Fri, 20 Sep 2024 20:02:03 +0000
Message-ID: <343340.patch.07e0e431b1d3@nixpkgs.nixlore.dev>
In-Reply-To: <343340@nixpkgs.nixlore.dev>
References: <343340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343340/commits/07e0e431b1d35e806c3512f488cf52ca7350a775
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qh/qhexedit2/package.nix | 66 +++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/qh/qhexedit2/package.nix

diff --git a/pkgs/by-name/qh/qhexedit2/package.nix b/pkgs/by-name/qh/qhexedit2/package.nix
new file mode 100644
index 000000000000..d8fb0aff0afb
--- /dev/null
+++ b/pkgs/by-name/qh/qhexedit2/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  fetchFromGitHub,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qhexedit2";
+  version = "0.8.9";
+
+  src = fetchFromGitHub {
+    owner = "Simsys";
+    repo = "qhexedit2";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-qg8dyXwAsTVSx85Ad7UYhr4d1aTRG9QbvC0uyOMcY8g=";
+  };
+
+  postPatch = ''
+    # Replace QPallete::Background with QPallete::Window in all files, since QPallete::Background was removed in Qt 6
+    find . -type f -exec sed -i 's/QPalette::Background/QPalette::Window/g' {} +
+  '';
+
+  nativeBuildInputs = [
+    qt6.qmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qttools
+    qt6.qtwayland
+  ];
+
+  qmakeFlags = [
+    "./example/qhexedit.pro"
+  ];
+
+  # A custom installPhase is needed because no [native] build input provides an installPhase hook
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp qhexedit $out/bin
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    # I would use testers.testVersion except for some reason it fails, even with my patches that add a --version flag
+    # TODO: Debug why testVersion reports a non-zero status code in the nix sandbox
+  };
+
+  meta = {
+    description = "Hex Editor for Qt";
+    homepage = "https://github.com/Simsys/qhexedit2";
+    changelog = "https://github.com/Simsys/qhexedit2/releases";
+    mainProgram = "qhexedit";
+    license = lib.licenses.lgpl21Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
