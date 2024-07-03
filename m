From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaleido: init at 0.2.1
Date: Wed, 03 Jul 2024 15:13:38 +0000
Message-ID: <324363.patch.5915fac8e357@nixpkgs.nixlore.dev>
In-Reply-To: <324363@nixpkgs.nixlore.dev>
References: <324363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324363/commits/5915fac8e35788e3a59a2ede0e54cc390491901e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaleido/package.nix | 86 +++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/ka/kaleido/package.nix

diff --git a/pkgs/by-name/ka/kaleido/package.nix b/pkgs/by-name/ka/kaleido/package.nix
new file mode 100644
index 000000000000..fd59eabc584f
--- /dev/null
+++ b/pkgs/by-name/ka/kaleido/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+  makeWrapper,
+  libGL,
+  kaleido,
+  testers,
+}:
+let
+  version = "0.2.1";
+  os = if stdenv.isLinux then "linux" else "mac";
+  arch =
+    if stdenv.isx86_64 then
+      "x64"
+    else if stdenv.isAarch64 then
+      "arm64"
+    else
+      throw "Unsupported architecture";
+  url = "https://github.com/plotly/Kaleido/releases/download/v${version}/kaleido_${os}_${arch}.zip";
+  hashes = {
+    x86_64-linux = "sha256-M46AZrGq8+9hTRSC0Rve+TwJVLIeSl764l+p19mUUZ8=";
+    aarch64-linux = "sha256-2XAkv/TiN2KXk950HE8m+mU6CL1GcsG3OZAbs9IMnNk=";
+    x86_64-darwin = "sha256-3ltsUa0sa1KpCPZImo56VPM0QSxPQ/juBdtl8zRpscE=";
+    aarch64-darwin = "sha256-TzKbKop5/YIUjoGMEBeXGeMcOpEnPlGVCtpsbEJYGC0=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "kaleido";
+  inherit version;
+
+  src = fetchzip {
+    inherit url;
+    hash = hashes.${stdenv.hostPlatform.system};
+    stripRoot = false;
+  };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [ stdenv.cc.cc.lib ];
+
+  runtimeDependencies = [ libGL ];
+
+  installPhase =
+    ''
+      mkdir -p $out/bin
+      cp $src/bin/kaleido $out/bin/kaleido
+    ''
+    + lib.optionalString stdenv.isLinux ''
+      mkdir -p $out/share/
+
+      mkdir -p $out/share/fonts
+      cp -r $src/etc/fonts/* $out/share/fonts/
+
+      mkdir -p $out/share/xdg
+      cp -r $src/xdg/* $out/xdg/
+
+      mkdir -p $out/lib
+      cp -r $src/lib/* $out/lib/
+
+      wrapProgram "$out/bin/kaleido" \
+        --prefix FONTCONFIG_PATH : "$out/share/fonts" \
+        --prefix XDG_DATA_HOME : "$out/share/xdg"
+    '';
+
+  passthru = {
+    tests.version = testers.testVersion { package = kaleido; };
+  };
+
+  meta = {
+    homepage = "https://github.com/plotly/Kaleido";
+    description = "Popcorn anime scraper/downloader + trackma wrapper";
+    changelog = "https://github.com/plotly/Kaleido/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    meta.sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "kaleido";
+  };
+}
