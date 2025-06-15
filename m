From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pcb-rnd: init at 3.1.7
Date: Sun, 15 Jun 2025 08:04:09 +0000
Message-ID: <416900.patch.0e2c7cc2a79d@nixpkgs.nixlore.dev>
In-Reply-To: <416900@nixpkgs.nixlore.dev>
References: <416900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416900/commits/0e2c7cc2a79d82d332a4be248a06b5d9f49d6344
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcb-rnd/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/pc/pcb-rnd/package.nix

diff --git a/pkgs/by-name/pc/pcb-rnd/package.nix b/pkgs/by-name/pc/pcb-rnd/package.nix
new file mode 100644
index 000000000000..9a23006f708e
--- /dev/null
+++ b/pkgs/by-name/pc/pcb-rnd/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  wrapGAppsHook4,
+  librnd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pcb-rnd";
+  version = "3.1.7";
+
+  # Alternative: https://salsa.debian.org/electronics-team/ringdove-eda/pcb-rnd
+  src = fetchurl {
+    url = "http://repo.hu/projects/pcb-rnd/releases/pcb-rnd-${finalAttrs.version}.tar.gz";
+    hash = "sha256-IUV2FbJwjIEBNIH0f16VKWqRoMAiYe7OeXpSHG3+KT0=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    librnd
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/icons/hicolor/scalable/apps
+    ln -s $out/share/doc/pcb-rnd/resources/logo.svg $out/share/icons/hicolor/scalable/apps/pcb-rnd.svg
+    install -Dm644 doc/resources/pcb-rnd.desktop -t $out/share/applications
+  '';
+
+  env = {
+    LIBRND_PREFIX = librnd.outPath;
+  };
+
+  meta = {
+    description = "Flexible, modular Printed Circuit Board editor";
+    homepage = "https://repo.hu/projects/pcb-rnd";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    teams = [ lib.teams.ngi ];
+    mainProgram = "pcb-rnd";
+    platforms = lib.platforms.unix;
+  };
+})
