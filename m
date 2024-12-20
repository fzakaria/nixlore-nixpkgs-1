From: "quinneden" <quinnyxboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] thorium: init at M126.0.6478.231
Date: Fri, 20 Dec 2024 23:13:05 +0000
Message-ID: <366956.patch.8a9560e66a9f@nixpkgs.nixlore.dev>
In-Reply-To: <366956@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956/commits/8a9560e66a9f965faf453abefa132df3d32bf9d0
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thorium/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/th/thorium/package.nix

diff --git a/pkgs/by-name/th/thorium/package.nix b/pkgs/by-name/th/thorium/package.nix
new file mode 100644
index 000000000000..319c11810640
--- /dev/null
+++ b/pkgs/by-name/th/thorium/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  fetchurl,
+  undmg,
+  lib,
+}:
+stdenv.mkDerivation (finalAttrs: rec {
+  pname = "thorium";
+  version = "M126.0.6478.231";
+
+  src = fetchurl {
+    url = "https://github.com/Alex313031/Thorium-MacOS/releases/download/M126.0.6478.231/Thorium_MacOS_ARM64.dmg";
+    hash = "sha256-BBqkNbQ7QjCMfU8yQkiRqV3g9ipjco1XKxR7VYVWhig=";
+  };
+
+  nativeBuildInputs = [ undmg ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    undmg ${src}
+    rm ./Applications
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -r ./Thorium.app $out/Applications
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Chromium fork for Linux, Windows, MacOS, Android, and Raspberry Pi named after radioactive element No. 90.";
+    homepage = "https://thorium.rocks/";
+    license = lib.licenses.bsd3;
+    mainProgram = "thorium";
+    maintainers = [ lib.maintainers.quinneden ];
+    platforms = [ "aarch64-darwin" ];
+  };
+})
