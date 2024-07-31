From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] noto-sans-arabic: init at 2.013
Date: Wed, 31 Jul 2024 17:34:26 +0000
Message-ID: <331341.patch.6c163a03c8e9@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/6c163a03c8e90faba7e74082688fca3a664d6c5c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-sans-arabic/package.nix | 42 ++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-sans-arabic/package.nix

diff --git a/pkgs/by-name/no/noto-sans-arabic/package.nix b/pkgs/by-name/no/noto-sans-arabic/package.nix
new file mode 100644
index 000000000000..cc529205353e
--- /dev/null
+++ b/pkgs/by-name/no/noto-sans-arabic/package.nix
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
+  pname = "noto-sans-arabic";
+  version = "2.013";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "arabic";
+    tag = "NotoSansArabic-v${finalAttrs.version}";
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
+  fontName = "sans-arabic";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoSansArabic-v"; };
+
+  meta = {
+    description = "Unmodulated (“sans serif”) design for texts in the Middle Eastern Arabic script";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Sans+Arabic";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
