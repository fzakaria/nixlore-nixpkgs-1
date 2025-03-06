From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] home-assistant-lovelace-modules.advanced-camera-card: init at 7.3.2
Date: Thu, 06 Mar 2025 03:41:54 +0000
Message-ID: <387487.patch.d4a1f41003ed@nixpkgs.nixlore.dev>
In-Reply-To: <387487@nixpkgs.nixlore.dev>
References: <387487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387487/commits/d4a1f41003ed01e7013a8e9e2ed6d1c53631a3f0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../advanced-camera-card/package.nix          | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix
new file mode 100644
index 000000000000..f17148a7df09
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "advanced-camera-card";
+  version = "7.3.2";
+
+  src = fetchzip {
+    url = "https://github.com/dermotduffy/advanced-camera-card/releases/download/v${version}/advanced-camera-card.zip";
+    hash = "sha256-N9G96yGas1hrB2zpUPrB+md7Nz2vg7/2NhyqNjFBlxM=";
+  };
+
+  # TODO: build from source once yarn berry support lands in nixpkgs
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d $out
+    install -m0644 *.js $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/dermotduffy/advanced-camera-card/releases/tag/v${version}";
+    description = "A comprehensive camera card for Home Assistant";
+    homepage = "https://github.com/dermotduffy/advanced-camera-card";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
