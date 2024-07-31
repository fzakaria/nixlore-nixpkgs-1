From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] noto-sans-mono: init at 2.014
Date: Wed, 31 Jul 2024 17:34:10 +0000
Message-ID: <331341.patch.a484448d3812@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/a484448d3812a3a20f979a3d7dd1c60409edc4d5
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-sans-mono/package.nix | 42 ++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-sans-mono/package.nix

diff --git a/pkgs/by-name/no/noto-sans-mono/package.nix b/pkgs/by-name/no/noto-sans-mono/package.nix
new file mode 100644
index 000000000000..d258e1442a09
--- /dev/null
+++ b/pkgs/by-name/no/noto-sans-mono/package.nix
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
+  pname = "noto-sans-mono";
+  version = "2.014";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "latin-greek-cyrillic";
+    tag = "NotoSansMono-v${finalAttrs.version}";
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
+  fontName = "sans-mono";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoSansMono-v"; };
+
+  meta = {
+    description = "Monospaced, unmodulated (“sans serif”) design suitable for programming code and other uses where a fixed-width font is needed";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Sans+Mono";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
