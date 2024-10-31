From: "fbettag" <franz@bett.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Transmission: add `darwin` .dmg and .app
Date: Thu, 31 Oct 2024 00:24:30 +0000
Message-ID: <352502.patch.93c8b56c3945@nixpkgs.nixlore.dev>
In-Reply-To: <352502@nixpkgs.nixlore.dev>
References: <352502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352502/commits/93c8b56c39456e34de1827e9498f250ecd53daa2
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/tr/transmission_4-bin/package.nix | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/tr/transmission_4-bin/package.nix

diff --git a/pkgs/by-name/tr/transmission_4-bin/package.nix b/pkgs/by-name/tr/transmission_4-bin/package.nix
new file mode 100644
index 000000000000..f25b6b62609f
--- /dev/null
+++ b/pkgs/by-name/tr/transmission_4-bin/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  lib,
+  transmission,
+  fetchurl,
+  _7zz,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "transmission_4-bin";
+  version = "4.0.6";
+
+  src = fetchurl {
+    url = "https://github.com/transmission/transmission/releases/download/${finalAttrs.version}/Transmission-${finalAttrs.version}.dmg";
+    hash = "sha256-5phX8VLgwvU4TMYDWGw9/ywwyT5nQmM0anAoY+cnfBo=";
+  };
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ _7zz ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r Transmission/Transmission.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  meta =
+    transmission.meta
+    // (with lib; {
+      maintainers = with maintainers; [ fbettag ];
+      platforms = platforms.darwin;
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    });
+})
