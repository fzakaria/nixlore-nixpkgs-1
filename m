From: "linuxissuper" <m+nix@linuxistcool.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chicago95-gtk-theme: init at 3.0.1
Date: Fri, 20 Jun 2025 13:17:01 +0000
Message-ID: <418440.patch.081780a8ebfb@nixpkgs.nixlore.dev>
In-Reply-To: <418440@nixpkgs.nixlore.dev>
References: <418440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418440/commits/081780a8ebfbdc364746c7f22311e675fde1b82e
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: j-k <dev@j-k.io>
Co-authored-by: awwpotato <awwpotato@voidq.com>
---
 .../ch/chicago95-gtk-theme/package.nix        | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ch/chicago95-gtk-theme/package.nix

diff --git a/pkgs/by-name/ch/chicago95-gtk-theme/package.nix b/pkgs/by-name/ch/chicago95-gtk-theme/package.nix
new file mode 100644
index 000000000000..38d893d978c3
--- /dev/null
+++ b/pkgs/by-name/ch/chicago95-gtk-theme/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "chicago95";
+  version = "3.0.1";
+
+  src = fetchFromGitHub {
+    owner = "grassmunk";
+    repo = "Chicago95";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EHcDIct2VeTsjbQWnKB2kwSFNb97dxuydAu+i/VquBA=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/themes
+    cp -a Theme/Chicago95 $out/share/themes
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Rendition of everyone's favorite 1995 Microsoft operating system for Linux";
+    homepage = "https://github.com/grassmunk/Chicago95";
+    changelog = "https://github.com/grassmunk/Chicago95/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      gpl3Plus # generally
+      mit # for the lightdm greeter
+    ];
+    maintainers = with lib.maintainers; [
+      linuxissuper
+      jk
+    ];
+    platforms = lib.platforms.all;
+  };
+})
