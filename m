From: "aikooo7" <prozinhopro1973@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rose-pine-cursor: init at 1.1.0
Date: Fri, 09 Feb 2024 23:37:17 +0000
Message-ID: <287612.patch.d444ffff4912@nixpkgs.nixlore.dev>
In-Reply-To: <287612@nixpkgs.nixlore.dev>
References: <287612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287612/commits/d444ffff4912071e33bbe47956c89fae059b4c2f
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix: meta

Co-authored-by: Jeremy <jtbx@duck.com>

fix: replace stdenv with stdenvNoCC

Co-authored-by: Jeremy <jtbx@duck.com>

style: fix indentation

Co-authored-by: Jeremy <jtbx@duck.com>

fix: replace r flag with R

Co-authored-by: Jeremy <jtbx@duck.com>

fix: variables

fix: add closing parentheses at the end of the file

feat: skip configure phase

feat: skip build phase

feat: add runhook for preInstall and postInstall in installPhase

Co-authored-by: Jeremy <jtbx@duck.com>

Revert "feat: skip configure phase"

This reverts commit db36e576edd31f6dd4c5ec7ee6281478e4002487.

Revert "feat: skip build phase"

This reverts commit 92a193b7d8aafe9d29f925592cfbf261b52daf3c.
---
 pkgs/by-name/ro/rose-pine-cursor/package.nix | 38 ++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ro/rose-pine-cursor/package.nix

diff --git a/pkgs/by-name/ro/rose-pine-cursor/package.nix b/pkgs/by-name/ro/rose-pine-cursor/package.nix
new file mode 100644
index 000000000000..812a52854afc
--- /dev/null
+++ b/pkgs/by-name/ro/rose-pine-cursor/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "rose-pine-cursor";
+  version = "1.1.0";
+
+  srcs = [
+    (fetchurl {
+      url = "https://github.com/rose-pine/cursor/releases/download/v${finalAttrs.version}/BreezeX-RosePine-Linux.tar.xz";
+      hash = "sha256-szDVnOjg5GAgn2OKl853K3jZ5rVsz2PIpQ6dlBKJoa8=";
+    })
+    (fetchurl {
+      url = "https://github.com/rose-pine/cursor/releases/download/v${finalAttrs.version}/BreezeX-RosePineDawn-Linux.tar.xz";
+      hash = "sha256-hanfwx9ooT1TbmcgCr63KVYwC1OIzTwjmxzi4Zjcrdg=";
+    })
+  ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/icons
+    cp -R BreezeX-RosePine-Linux $out/share/icons/
+    cp -R BreezeX-RosePineDawn-Linux $out/share/icons/
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Soho vibes for Cursors";
+    downloadPage = "https://github.com/rose-pine/cursor/releases";
+    homepage = "https://rosepinetheme.com/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ aikooo7 ];
+  };
+})
