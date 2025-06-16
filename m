From: "NilaTheDragon" <nilathedragon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bink-player: init at 2025.05
Date: Mon, 16 Jun 2025 23:36:36 +0000
Message-ID: <417387.patch.a476a98b1221@nixpkgs.nixlore.dev>
In-Reply-To: <417387@nixpkgs.nixlore.dev>
References: <417387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417387/commits/a476a98b1221990096e16a8180ab572fe22a8d61
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bink-player/package.nix | 57 +++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/bi/bink-player/package.nix

diff --git a/pkgs/by-name/bi/bink-player/package.nix b/pkgs/by-name/bi/bink-player/package.nix
new file mode 100644
index 000000000000..5bd2442cb32e
--- /dev/null
+++ b/pkgs/by-name/bi/bink-player/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  p7zip,
+  libGL,
+  libX11,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bink-player";
+  version = "2025.05";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20250602103030if_/https://www.radgametools.com/down/Bink/BinkLinuxPlayer.7z";
+    hash = "sha256-A3IDQtdYlIcU2U8uieQI6xe1SvW4BqH+5ZwPYJxr83M=";
+  };
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    7z x $src
+
+    runHook postUnpack
+  '';
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    p7zip
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    libGL
+    libX11
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 BinkPlayer64 -t $out/bin/
+    install -Dm755 BinkPlayer -t $out/bin/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Play videos in the Bink format";
+    homepage = "https://www.radgametools.com/bnkmain.htm";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    mainProgram = "BinkPlayer64";
+    maintainers = with lib.maintainers; [ nilathedragon ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
