From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openmono, openmono-nerd, openmono-kinky: init at 1.001
Date: Wed, 02 Dec 2026 21:23:15 +0000
Message-ID: <596814.patch.e3b3b930e912@nixpkgs.nixlore.dev>
In-Reply-To: <596814@nixpkgs.nixlore.dev>
References: <596814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596814/commits/e3b3b930e9120957ef5da3599f1bfddb07e4177e
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202212315.FlluOQcwVFuhFlUf91bKmQRwqwozigclLi2d6_AbnBo@z>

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
index 000000000000..940531f24174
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
+    hash = "sha256-sFRHL2l3DaDcaHwc+PfP/v/1cCXcESNc/uNlclV4p5Y=";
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
index 000000000000..761d40ed8a0e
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
+    hash = "sha256-HOQfwJ7BgCROzBwV0B2it1X+SRKMR5ZLiiPnYx3A5mc=";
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
index 000000000000..cc940b518c37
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
+  version = "1.001";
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
+    hash = "sha256-lDK1CMseeoOSYmFuaWfFjNr88Y0e9tukbRGsNpVjdHc=";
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
