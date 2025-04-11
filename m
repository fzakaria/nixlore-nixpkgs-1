From: "Michael van Straten" <michael@vanstraten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ugreen-leds-cli: init at 0.3
Date: Fri, 11 Apr 2025 13:47:15 +0000
Message-ID: <397944.patch.94415470108a@nixpkgs.nixlore.dev>
In-Reply-To: <397944@nixpkgs.nixlore.dev>
References: <397944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397944/commits/94415470108a28469053a912c8284a528ca32b9f
X-GitHub-Login: michaelvanstraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An LED Command-line Tool for UGREEN's DX/DXP NAS Series
---
 pkgs/by-name/ug/ugreen-leds-cli/package.nix | 40 +++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ug/ugreen-leds-cli/package.nix

diff --git a/pkgs/by-name/ug/ugreen-leds-cli/package.nix b/pkgs/by-name/ug/ugreen-leds-cli/package.nix
new file mode 100644
index 000000000000..e772db261366
--- /dev/null
+++ b/pkgs/by-name/ug/ugreen-leds-cli/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ugreen-leds-cli";
+  version = "0.3";
+
+  src = fetchFromGitHub {
+    owner = "miskcoo";
+    repo = "ugreen_leds_controller";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eSTOUHs4y6n4cacpjQAp4JIfyu40aBJEMsvuCN6RFZc=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/cli";
+
+  passthru.updateScript = nix-update-script { };
+
+  postPatch = ''
+    substituteInPlace Makefile --replace-warn "-static" ""
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 ugreen_leds_cli $out/bin/ugreen_leds_cli
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "CLI tool to control UGREEN NAS LEDs";
+    homepage = "https://github.com/miskcoo/ugreen_leds_controller";
+    license = lib.licenses.mit;
+    mainProgram = "ugreen_leds_cli";
+    maintainers = with lib.maintainers; [ michaelvanstraten ];
+    platforms = lib.platforms.linux;
+  };
+})
