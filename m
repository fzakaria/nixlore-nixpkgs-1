From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volatility2-bin: init at 2.6.1
Date: Wed, 05 Feb 2025 10:38:34 +0000
Message-ID: <379568.patch.0b58bee21d3d@nixpkgs.nixlore.dev>
In-Reply-To: <379568@nixpkgs.nixlore.dev>
References: <379568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379568/commits/0b58bee21d3dd09e2ed15816c7ff0febb6a4a5dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Emily Trau <emily@downunderctf.com>
(cherry picked from commit 4bb0cf44b826590bab79659ba014551cd09b2b9a)
---
 pkgs/by-name/vo/volatility2-bin/package.nix | 70 +++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/vo/volatility2-bin/package.nix

diff --git a/pkgs/by-name/vo/volatility2-bin/package.nix b/pkgs/by-name/vo/volatility2-bin/package.nix
new file mode 100644
index 000000000000..288d198e338e
--- /dev/null
+++ b/pkgs/by-name/vo/volatility2-bin/package.nix
@@ -0,0 +1,70 @@
+{
+  stdenv,
+  fetchzip,
+  lib,
+  autoPatchelfHook,
+  libz,
+}:
+let
+  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
+  suffix =
+    {
+      x86_64-linux = "lin64_standalone";
+      x86_64-darwin = "mac64_standalone";
+    }
+    .${stdenv.hostPlatform.system} or throwSystem;
+  hash =
+    {
+      x86_64-linux = "sha256-ucG6oR4gBRUjMmHRr9QNenc04ENvwLvyCzSAqIoAiwM=";
+      x86_64-darwin = "sha256-BObRSSGUra1y/oo3ZFfIGi2PdHDX2gZy315x7R9DQPk=";
+    }
+    .${stdenv.hostPlatform.system} or throwSystem;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "volatility2-bin";
+  version = "2.6.1";
+
+  src = fetchzip {
+    url = "https://github.com/volatilityfoundation/volatility/releases/download/${finalAttrs.version}/volatility_${lib.versions.majorMinor finalAttrs.version}_${suffix}.zip";
+    stripRoot = true;
+    inherit hash;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontStrip = true;
+
+  buildInputs = [
+    libz
+  ];
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install $src/volatility_2.6_${suffix} -D -T $out/bin/volatility2
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      ${stdenv.cc.targetPrefix}install_name_tool \
+        -change /usr/lib/libz.1.dylib "${libz}/lib/libz.1.dylib" \
+        $out/bin/volatility2
+    ''}
+    ln -s $out/bin/volatility2 $out/bin/vol2
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://volatilityfoundation.org/";
+    mainProgram = "volatility2";
+    description = "An advanced memory forensics framework";
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
+    maintainers = with lib.maintainers; [ ivyfanchiang ];
+    license = lib.licenses.gpl2Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    changelog = "https://github.com/volatilityfoundation/volatility/releases/tag/${finalAttrs.version}";
+  };
+})
