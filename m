From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libloragw-2g4: init at 1.1.0
Date: Tue, 05 Nov 2024 22:16:42 +0000
Message-ID: <353921.patch.6bd22a9174b1@nixpkgs.nixlore.dev>
In-Reply-To: <353921@nixpkgs.nixlore.dev>
References: <353921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353921/commits/6bd22a9174b1bad5ca4c0cc17fd2caf1ef0be34c
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libloragw-2g4/package.nix | 49 +++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/li/libloragw-2g4/package.nix

diff --git a/pkgs/by-name/li/libloragw-2g4/package.nix b/pkgs/by-name/li/libloragw-2g4/package.nix
new file mode 100644
index 000000000000..820b6185ebb0
--- /dev/null
+++ b/pkgs/by-name/li/libloragw-2g4/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libloragw-2g4";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Lora-net";
+    repo = "gateway_2g4_hal";
+    rev = "refs/tags/V${finalAttrs.version}";
+    hash = "sha256-EvsYCkZ55nEdZXhxp7AjCw954+uUIoi2Fc3xhaIjZys=";
+  };
+
+  passthru.updateScript = gitUpdater { rev-prefix = "V"; };
+
+  makeFlags = [
+    "-e"
+    "-C"
+    "libloragw"
+  ];
+
+  preBuild = ''
+    make -C libtools
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{lib,include/libloragw-2g4}
+    cp libloragw/libloragw.a $out/lib/libloragw-2g4.a
+    cp libloragw/inc/* $out/include/libloragw-2g4
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "LoRa 2.4Ghz Gateway - Linux host Hardware Abstraction Layer, and tools (Packet Forwarder...)";
+    license = [
+      lib.licenses.bsd3
+      lib.licenses.mit
+    ];
+    maintainers = [ lib.maintainers.stv0g ];
+    platforms = lib.platforms.linux;
+  };
+})
