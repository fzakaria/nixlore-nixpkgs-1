From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] noto-sans-symbols: init at 2.003
Date: Wed, 31 Jul 2024 17:34:18 +0000
Message-ID: <331341.patch.4d3c5ce5516a@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/4d3c5ce5516a5f6bd7e7fd85d877c6d3912b01b3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-sans-symbols/package.nix | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-sans-symbols/package.nix

diff --git a/pkgs/by-name/no/noto-sans-symbols/package.nix b/pkgs/by-name/no/noto-sans-symbols/package.nix
new file mode 100644
index 000000000000..fce7256f1a62
--- /dev/null
+++ b/pkgs/by-name/no/noto-sans-symbols/package.nix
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
+  pname = "noto-sans-symbols";
+  version = "2.003";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "symbols";
+    tag = "NotoSansSymbols-v${finalAttrs.version}";
+    hash = "sha256-IXsAvbSweKTPyuy96NC+n6uXQDgwD2Z80ywqYyZJIiQ=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "sans-symbols";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoSansSymbols-v"; };
+
+  meta = {
+    description = "Unmodulated (“sans serif”) design for texts in Symbols";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Sans+Symbols";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
