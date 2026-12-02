From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmono, openmono-nerd, openmono-kinky: init at 1.002
Date: Wed, 02 Dec 2026 21:23:15 +0000
Message-ID: <596814.patch.e2be75bf5900@nixpkgs.nixlore.dev>
In-Reply-To: <596814@nixpkgs.nixlore.dev>
References: <596814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596814/commits/e2be75bf5900e6620110a2388a2e608dcc97f117
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (openai/gpt-6.1-sol)
---
 pkgs/by-name/op/openmono-kinky/package.nix | 47 +++++++++++++++++
 pkgs/by-name/op/openmono-nerd/package.nix  | 57 ++++++++++++++++++++
 pkgs/by-name/op/openmono/package.nix       | 60 ++++++++++++++++++++++
 3 files changed, 164 insertions(+)
 create mode 100644 pkgs/by-name/op/openmono-kinky/package.nix
 create mode 100644 pkgs/by-name/op/openmono-nerd/package.nix
 create mode 100644 pkgs/by-name/op/openmono/package.nix

diff --git a/pkgs/by-name/op/openmono-kinky/package.nix b/pkgs/by-name/op/openmono-kinky/package.nix
new file mode 100644
index 000000000000..ef883de64d01
--- /dev/null
+++ b/pkgs/by-name/op/openmono-kinky/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  installFonts,
+  openmono,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "openmono-kinky";
+
+  # openmono's updateScript also updates this version.
+  # nixpkgs-update: no auto update
+  inherit (openmono) version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchurl {
+    url = "https://github.com/anomalyco/openmono/releases/download/v${finalAttrs.version}/OpenMonoKinky-${finalAttrs.version}.zip";
+    hash = "sha256-OdCqTxsx7xfUetr6laDHYAVgWH7rgzrfztL78kV4xCU=";
+  };
+
+  nativeBuildInputs = [
+    unzip
+    installFonts
+  ];
+
+  postInstall = ''
+    install -Dm644 OFL.txt "$out/share/doc/${finalAttrs.pname}/OFL.txt"
+  '';
+
+  meta = {
+    description = "OpenMono font family with eleven alternate letter shapes";
+    homepage = "https://github.com/anomalyco/openmono";
+    changelog = "https://github.com/anomalyco/openmono/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.ofl;
+    maintainers = [ lib.maintainers.r1w1s1 ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/op/openmono-nerd/package.nix b/pkgs/by-name/op/openmono-nerd/package.nix
new file mode 100644
index 000000000000..eace041b472c
--- /dev/null
+++ b/pkgs/by-name/op/openmono-nerd/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  installFonts,
+  openmono,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "openmono-nerd";
+
+  # openmono's updateScript also updates this version.
+  # nixpkgs-update: no auto update
+  inherit (openmono) version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchurl {
+    url = "https://github.com/anomalyco/openmono/releases/download/v${finalAttrs.version}/OpenMonoNerd-${finalAttrs.version}.zip";
+    hash = "sha256-d+y+P6KSSFQ7Z5+KnbsWcHB0ND3+BvtCvSM/tdEVSeo=";
+  };
+
+  nativeBuildInputs = [
+    unzip
+    installFonts
+  ];
+
+  postInstall = ''
+    install -Dm644 -t "$out/share/doc/${finalAttrs.pname}" OFL.txt NERD-FONTS.md
+    cp -r licenses "$out/share/doc/${finalAttrs.pname}/licenses"
+  '';
+
+  meta = {
+    description = "OpenMono font with single-cell Nerd Fonts icons for terminals";
+    homepage = "https://github.com/anomalyco/openmono";
+    changelog = "https://github.com/anomalyco/openmono/releases/tag/v${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      AND [
+        ofl
+        mit
+        bitstreamVera
+        cc-by-40
+        unlicense
+        asl20
+      ];
+    maintainers = [ lib.maintainers.r1w1s1 ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/op/openmono/package.nix b/pkgs/by-name/op/openmono/package.nix
new file mode 100644
index 000000000000..5f9b31282857
--- /dev/null
+++ b/pkgs/by-name/op/openmono/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  installFonts,
+  nix-update-script,
+  openmono-nerd,
+  openmono-kinky,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "openmono";
+  version = "1.002";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchurl {
+    url = "https://github.com/anomalyco/openmono/releases/download/v${finalAttrs.version}/OpenMono-${finalAttrs.version}.zip";
+    hash = "sha256-KwfTgROJPYysY5irBdJ/Ngq1BdCkE+sYNN8No97RYTs=";
+  };
+
+  nativeBuildInputs = [
+    unzip
+    installFonts
+  ];
+
+  postInstall = ''
+    install -Dm644 OFL.txt "$out/share/doc/${finalAttrs.pname}/OFL.txt"
+  '';
+
+  passthru = {
+    inherit openmono-nerd openmono-kinky;
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex=^v([0-9.]+)$"
+        "--subpackage"
+        "openmono-nerd"
+        "--subpackage"
+        "openmono-kinky"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Monospace font family for code and terminals with ligatures, nine weights and five widths";
+    homepage = "https://github.com/anomalyco/openmono";
+    changelog = "https://github.com/anomalyco/openmono/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.ofl;
+    maintainers = [ lib.maintainers.r1w1s1 ];
+    platforms = lib.platforms.all;
+  };
+})
