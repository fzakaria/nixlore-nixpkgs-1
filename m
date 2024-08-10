From: "Igor Rzegocki" <igor@rzegocki.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] whatsie: init at 4.15.3
Date: Sat, 10 Aug 2024 14:51:59 +0000
Message-ID: <333700.patch.87480a333494@nixpkgs.nixlore.dev>
In-Reply-To: <333700@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700/commits/87480a3334945a779f3665f434a09f263d4b379b
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsie/package.nix | 58 +++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/wh/whatsie/package.nix

diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
new file mode 100644
index 000000000000..f92335885d79
--- /dev/null
+++ b/pkgs/by-name/wh/whatsie/package.nix
@@ -0,0 +1,58 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  libX11,
+  libxcb,
+  qt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "whatsie";
+  version = "4.15.3";
+
+  src = fetchFromGitHub {
+    owner = "keshavbhatt";
+    repo = "whatsie";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-fbbyh8Q1jbKY+4ZEexDvIrhdcP+uCYAnhtUQsSqS0jw=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  buildInputs = [
+    libX11
+    libxcb
+    qt5.qtwebengine
+  ];
+
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+    qt5.qmake
+  ];
+
+  strictDeps = false;
+
+  enableParallelBuilding = true;
+
+  preBuild = ''
+    export QT_WEBENGINE_ICU_DATA_DIR=${qt5.qtwebengine.out}/resources
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 whatsie -t $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/keshavbhatt/whatsie";
+    description = "Feature rich WhatsApp Client for Desktop Linux";
+    license = lib.licenses.mit;
+    mainProgram = "whatsie";
+    maintainers = with lib.maintainers; [ ajgon ];
+    platforms = lib.platforms.linux;
+  };
+})
