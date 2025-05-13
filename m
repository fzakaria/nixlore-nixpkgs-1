From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qca-swiss-army-knife: init at e53ea716
Date: Tue, 13 May 2025 08:03:14 +0000
Message-ID: <406698.patch.d50de3aaf84e@nixpkgs.nixlore.dev>
In-Reply-To: <406698@nixpkgs.nixlore.dev>
References: <406698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406698/commits/d50de3aaf84eb0d6cb6380cf13075393eb919535
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This utility is needed to package Qualcomm Atheros chipset firmware.
---
 .../qc/qca-swiss-army-knife/package.nix       | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/qc/qca-swiss-army-knife/package.nix

diff --git a/pkgs/by-name/qc/qca-swiss-army-knife/package.nix b/pkgs/by-name/qc/qca-swiss-army-knife/package.nix
new file mode 100644
index 000000000000..49f7971cd17c
--- /dev/null
+++ b/pkgs/by-name/qc/qca-swiss-army-knife/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  python3,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalPackage: {
+  pname = "qca-swiss-army-knife";
+  version = lib.substring 0 8 finalPackage.src.rev;
+  src = fetchFromGitHub {
+    owner = "qca";
+    repo = "qca-swiss-army-knife";
+    rev = "e53ea71655c9f8a23f4bed7731fca53f0e96cdbd";
+    hash = "sha256-OtK17Wk+jKKBf1Me6pduiZUXxkK31kGva/Bf/shFU6Q=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  buildInputs = [ python3 ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp tools/scripts/ath{10,11,12}k/* $out/bin/
+    chmod +x $out/bin/*
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-branch=master"
+    ];
+  };
+
+  meta = {
+    description = "Firmware utilities for ath10k and later chipsets";
+    homepage = "https://github.com/qca/qca-swiss-army-knife";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ numinit ];
+    platforms = with lib.platforms; linux;
+  };
+})
