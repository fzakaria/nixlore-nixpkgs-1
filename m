From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] noto-sans-devanagari: init at 2.006
Date: Wed, 31 Jul 2024 17:34:13 +0000
Message-ID: <331341.patch.96dba1a01285@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/96dba1a01285da3477d036e3cab4e39f79fa5a37
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../no/noto-sans-devanagari/package.nix       | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-sans-devanagari/package.nix

diff --git a/pkgs/by-name/no/noto-sans-devanagari/package.nix b/pkgs/by-name/no/noto-sans-devanagari/package.nix
new file mode 100644
index 000000000000..b7a4b31255d6
--- /dev/null
+++ b/pkgs/by-name/no/noto-sans-devanagari/package.nix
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
+  pname = "noto-sans-devanagari";
+  version = "2.006";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "devanagari";
+    tag = "NotoSansDevanagari-v${finalAttrs.version}";
+    hash = "sha256-hhzTvFkGAZMvUVSN3nPENvTiHDJIxYSPq6HqdNuOfiI=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "sans-devanagari";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoSansDevanagari-v"; };
+
+  meta = {
+    description = "Unmodulated (“sans serif”) design for texts in the Indic Devanagari script";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Sans+Devanagari";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
