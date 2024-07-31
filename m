From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] noto-sans: init at 2.013
Date: Wed, 31 Jul 2024 17:34:08 +0000
Message-ID: <331341.patch.98822794dbfd@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/98822794dbfd0df204b579a47583c2c2d4584ed2
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-sans/package.nix | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-sans/package.nix

diff --git a/pkgs/by-name/no/noto-sans/package.nix b/pkgs/by-name/no/noto-sans/package.nix
new file mode 100644
index 000000000000..7038e925e18a
--- /dev/null
+++ b/pkgs/by-name/no/noto-sans/package.nix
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
+  pname = "noto-sans";
+  version = "2.013";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "latin-greek-cyrillic";
+    tag = "NotoSans-v${finalAttrs.version}";
+    hash = "sha256-guiiPnvlJPA7g5MRFoffj91q3ETljh1bIJDV/vP7qww=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "sans";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoSans-v"; };
+
+  meta = {
+    description = "Unmodulated (“sans serif”) design for texts in the Latin, Cyrillic and Greek scripts";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Sans";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
