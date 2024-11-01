From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synchrony: init at 2.4.5
Date: Fri, 01 Nov 2024 10:39:25 +0000
Message-ID: <352833.patch.a9ffe7e3e5f1@nixpkgs.nixlore.dev>
In-Reply-To: <352833@nixpkgs.nixlore.dev>
References: <352833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352833/commits/a9ffe7e3e5f159fd124bfa354497376d8fc9ca48
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/synchrony/package.nix | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/sy/synchrony/package.nix

diff --git a/pkgs/by-name/sy/synchrony/package.nix b/pkgs/by-name/sy/synchrony/package.nix
new file mode 100644
index 000000000000..9027cc93e593
--- /dev/null
+++ b/pkgs/by-name/sy/synchrony/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  pnpm,
+  nix-update-script,
+  fetchurl,
+  runCommand,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "synchrony";
+  version = "2.4.5";
+
+  src = fetchFromGitHub {
+    owner = "relative";
+    repo = "synchrony";
+    rev = finalAttrs.version;
+    hash = "sha256-nJ6H1SZAQCG6U3BPEPmm+BGQa8Af+Vb1E+Lv8lIqDBE=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm.configHook
+  ];
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-+hS4UK7sncCxv6o5Yl72AeY+LSGLnUTnKosAYB6QsP0=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -Dm755 dist/{index,cli}.js -t $out/share/synchrony
+    cp -r node_modules $out/share/synchrony
+    ln -s $out/share/synchrony/cli.js $out/bin/synchrony
+
+    runHook postInstall
+  '';
+
+  fixupPhase = ''
+    runHook preFixup
+
+    substituteInPlace $out/share/synchrony/cli.js \
+      --replace-fail "require('../')" "require('$out/share/synchrony')"
+    patchShebangs $out/share/synchrony/cli.js
+
+    runHook postFixup
+  '';
+
+  passthru = {
+    tests.deobfuscate =
+      let
+        obfuscated = fetchurl {
+          url = "https://gist.github.com/relative/79e392bced4b9bed8fd076f834e06dee/raw/obfuscated.js";
+          hash = "sha256-AQWKVIyb6x3wWG3bMMqIJWsV26S9W5Xd+QVB26zu8LA=";
+        };
+      in
+      runCommand "synchrony-test" { } ''
+        mkdir -p $out
+        ${lib.getExe finalAttrs.finalPackage} deobfuscate ${obfuscated} -o $out/deobfuscated.js
+      '';
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Simple deobfuscator for mangled or obfuscated JavaScript files";
+    homepage = "https://deobfuscate.relative.im/";
+    license = with lib.licenses; [ gpl3Only ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+    inherit (nodejs.meta) platforms;
+    mainProgram = "synchrony";
+  };
+})
