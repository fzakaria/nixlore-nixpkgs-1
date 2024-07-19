From: =?utf-8?q?Luis_Qui=C3=B1ones?= <lpaandres2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] encore: init at version 1.39.3
Date: Fri, 19 Jul 2024 20:38:51 +0000
Message-ID: <328519.patch.214032e12172@nixpkgs.nixlore.dev>
In-Reply-To: <328519@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519/commits/214032e12172802e96614ca5054d88bc4926df20
X-GitHub-Login: luisnquin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/encore/package.nix | 69 ++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/en/encore/package.nix

diff --git a/pkgs/by-name/en/encore/package.nix b/pkgs/by-name/en/encore/package.nix
new file mode 100644
index 000000000000..2b45f85b09ed
--- /dev/null
+++ b/pkgs/by-name/en/encore/package.nix
@@ -0,0 +1,69 @@
+{
+  autoPatchelfHook,
+  makeWrapper,
+  stdenv,
+  lib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "encore";
+  version = "1.39.3";
+
+  src =
+    let
+      platform = stdenv.targetPlatform;
+
+      goarch =
+        {
+          "aarch64" = "arm64";
+          "x86_64" = "amd64";
+        }
+        .${platform.parsed.cpu.name} or (throw "Unsupported system: ${platform.parsed.cpu.name}");
+
+      goos = platform.parsed.kernel.name;
+    in
+    builtins.fetchurl {
+      url = "https://d2f391esomvqpi.cloudfront.net/encore-${finalAttrs.version}-${goos}_${goarch}.tar.gz";
+      sha256 = "05abmp45rym9g7n1l1935bpzm8a6vjnv0kpv9aj3kidssll18s3x";
+    };
+
+  nativeBuildInputs = [
+    makeWrapper
+    autoPatchelfHook
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    tar -xvzf $src
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share}
+
+    cp -r {encore-go,runtimes} $out/share
+    cp -r bin/* $out/bin
+
+    wrapProgram $out/bin/encore \
+      --set ENCORE_RUNTIMES_PATH $out/share/runtimes \
+      --set ENCORE_GOROOT $out/share/encore-go \
+      --set GOROOT $out/share/encore-go
+
+    wrapProgram $out/bin/tsparser-encore \
+      --set ENCORE_JS_RUNTIME_PATH $out/share/runtimes/js
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Backend Development Platform to create event-driven and distributed systems";
+    homepage = "https://encore.dev";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ luisnquin ];
+    platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "encore";
+  };
+})
