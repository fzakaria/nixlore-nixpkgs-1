From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] noto-kufi-arabic: init at 2.110
Date: Wed, 31 Jul 2024 17:34:27 +0000
Message-ID: <331341.patch.9c9f71379e51@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/9c9f71379e51355b7837d4763fde58ecf6a3f101
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-kufi-arabic/package.nix | 42 ++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-kufi-arabic/package.nix

diff --git a/pkgs/by-name/no/noto-kufi-arabic/package.nix b/pkgs/by-name/no/noto-kufi-arabic/package.nix
new file mode 100644
index 000000000000..ef9966a3ea42
--- /dev/null
+++ b/pkgs/by-name/no/noto-kufi-arabic/package.nix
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
+  pname = "noto-kufi-arabic";
+  version = "2.110";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "arabic";
+    tag = "NotoKufiArabic-v${finalAttrs.version}";
+    hash = "sha256-HdoUF+HaiTAIMWjUTFrxuGL/taLzfei2rda9eaxPsFI=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "kufi-arabic";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoKufiArabic-v"; };
+
+  meta = {
+    description = "Simplified, unmodulated (“sans serif”) Kufi design mainly for texts in larger font sizes in the Middle Eastern Arabic script";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Kufi+Arabic";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
