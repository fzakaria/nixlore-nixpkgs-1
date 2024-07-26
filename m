From: "pcasaretto" <pcasaretto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imhex-bin: init at 1.35.4
Date: Fri, 26 Jul 2024 22:23:33 +0000
Message-ID: <330284.patch.3ef646b32377@nixpkgs.nixlore.dev>
In-Reply-To: <330284@nixpkgs.nixlore.dev>
References: <330284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330284/commits/3ef646b323773c0f8c63e97a201e247322cb340b
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imhex-bin/package.nix | 46 +++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/im/imhex-bin/package.nix

diff --git a/pkgs/by-name/im/imhex-bin/package.nix b/pkgs/by-name/im/imhex-bin/package.nix
new file mode 100644
index 000000000000..e47d49138098
--- /dev/null
+++ b/pkgs/by-name/im/imhex-bin/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenvNoCC,
+  _7zz,
+  fetchurl,
+  makeWrapper,
+  lib,
+  nix-update-script,
+}:
+let
+  arch = if stdenvNoCC.hostPlatform.isAarch64 then "arm64" else "x86_64";
+in
+stdenvNoCC.mkDerivation rec {
+  pname = "imhex-bin";
+  version = "1.35.4";
+
+  src = fetchurl {
+    url = "https://github.com/WerWolv/ImHex/releases/download/v${version}/imhex-${version}-macOS-${arch}.dmg";
+    hash = "sha256-mGnYl/c4j9fbhEj1akxMthS0+c6eL5lyOe1DXtmOdIs=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    _7zz
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/{bin,Applications}
+    cp -r ImHex.app $out/Applications/
+    makeWrapper $out/Applications/ImHex.app/Contents/MacOS/imhex $out/bin/imhex
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Hex Editor for Reverse Engineers, Programmers and people who value their retinas when working at 3 AM";
+    homepage = "https://github.com/WerWolv/ImHex";
+    mainProgram = "imhex";
+    license = with licenses; [ gpl2Only ];
+    maintainers = with maintainers; [ pcasaretto ];
+    platforms = platforms.darwin;
+  };
+}
