From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] noto-serif-devanagari: init at 2.006
Date: Wed, 31 Jul 2024 17:34:14 +0000
Message-ID: <331341.patch.ae0e68911ab0@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/ae0e68911ab059858ef6369273af64ab731ae941
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../no/noto-serif-devanagari/package.nix      | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-serif-devanagari/package.nix

diff --git a/pkgs/by-name/no/noto-serif-devanagari/package.nix b/pkgs/by-name/no/noto-serif-devanagari/package.nix
new file mode 100644
index 000000000000..f1b513eaa1a2
--- /dev/null
+++ b/pkgs/by-name/no/noto-serif-devanagari/package.nix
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
+  pname = "noto-serif-devanagari";
+  version = "2.006";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "devanagari";
+    tag = "NotoSerifDevanagari-v${finalAttrs.version}";
+    hash = "sha256-V+ikOT0EbtLPsnauNIIOimUUoxFKCCxIJRPIgZusPZE=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "serif-devanagari";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoSerifDevanagari-v"; };
+
+  meta = {
+    description = "Modulated (“serif”) design for texts in the Indic Devanagari script";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Serif+Devanagari";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
