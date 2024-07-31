From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] noto-serif: init at 2.013
Date: Wed, 31 Jul 2024 17:34:09 +0000
Message-ID: <331341.patch.603e3b9b4153@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/603e3b9b41535de5f0939755ebeae57815bb9a13
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-serif/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-serif/package.nix

diff --git a/pkgs/by-name/no/noto-serif/package.nix b/pkgs/by-name/no/noto-serif/package.nix
new file mode 100644
index 000000000000..8d9d2ef3140e
--- /dev/null
+++ b/pkgs/by-name/no/noto-serif/package.nix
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
+  pname = "noto-serif";
+  version = "2.013";
+
+  strictdeps = true;
+  __structuredattrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "latin-greek-cyrillic";
+    tag = "NotoSerif-v${finalAttrs.version}";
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
+  fontName = "serif";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoSerif-v"; };
+
+  meta = {
+    description = "Modulated (“serif”) design for texts in the Latin, Cyrillic and Greek scripts";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Serif";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
