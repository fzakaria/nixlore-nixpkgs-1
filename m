From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifont-csur: init at v16.0.02
Date: Wed, 12 Feb 2025 14:44:55 +0000
Message-ID: <381477.patch.6b2689b8ede6@nixpkgs.nixlore.dev>
In-Reply-To: <381477@nixpkgs.nixlore.dev>
References: <381477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381477/commits/6b2689b8ede6ab912c1b7885ee72dcdfdf17e5c3
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RESOLVES #379591
---
 pkgs/by-name/un/unifont-csur/package.nix | 31 ++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/un/unifont-csur/package.nix

diff --git a/pkgs/by-name/un/unifont-csur/package.nix b/pkgs/by-name/un/unifont-csur/package.nix
new file mode 100644
index 000000000000..576f48bd0d22
--- /dev/null
+++ b/pkgs/by-name/un/unifont-csur/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "unifont-csur";
+  version = "16.0.02";
+
+  src = fetchurl {
+    url = "https://unifoundry.com/pub/unifont/unifont-${finalAttrs.version}/font-builds/unifont_csur-${finalAttrs.version}.otf";
+    hash = "sha256-orLV0a0dQUAnzWnSTD1ALfbAsqWtFscH3rMCDyaXNfo=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 $src $out/share/fonts/truetype/unifont_csur.ttf
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Unifont CSUR - Private Use Area font covering ConScript Unicode Registry";
+    homepage = "https://unifoundry.com/unifont/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.qxrein ];
+  };
+})
