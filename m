From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] noto-naskh-arabic: init at 2.021
Date: Wed, 31 Jul 2024 17:34:25 +0000
Message-ID: <331341.patch.e71ad7469edc@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/e71ad7469edca11c97363f453b96011ab160384d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-naskh-arabic/package.nix | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-naskh-arabic/package.nix

diff --git a/pkgs/by-name/no/noto-naskh-arabic/package.nix b/pkgs/by-name/no/noto-naskh-arabic/package.nix
new file mode 100644
index 000000000000..6c96ce107c0a
--- /dev/null
+++ b/pkgs/by-name/no/noto-naskh-arabic/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  notobuilder,
+  installFonts,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "noto-naskh-arabic";
+  version = "2.021";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "arabic";
+    tag = "NotoNaskhArabic-v${finalAttrs.version}";
+    hash = "sha256-D4vbL51ZzSFZRH+qOKUUFfw7kq1NXlui5Xx/dVaNG8Y=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "naskh-arabic";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoNaskhArabic-v"; };
+
+  meta = {
+    description = "Modulated (“serif”) Naskh design, suitable for texts in the Middle Eastern Arabic script and for use together with serif fonts";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Naskh+Arabic";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
