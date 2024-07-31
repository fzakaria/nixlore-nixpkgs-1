From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] noto-sans-anatolian-hieroglyphs: init at 2.001
Date: Wed, 31 Jul 2024 17:34:24 +0000
Message-ID: <331341.patch.08768168c7e1@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/08768168c7e10f79f2e43fb432c0c1f2980d73b9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-sans-anatolian-hieroglyphs/package.nix

diff --git a/pkgs/by-name/no/noto-sans-anatolian-hieroglyphs/package.nix b/pkgs/by-name/no/noto-sans-anatolian-hieroglyphs/package.nix
new file mode 100644
index 000000000000..3b21f0df0d12
--- /dev/null
+++ b/pkgs/by-name/no/noto-sans-anatolian-hieroglyphs/package.nix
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
+  pname = "noto-sans-anatolian-hieroglyphs";
+  version = "2.001";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "anatolian-hieroglyphs";
+    tag = "NotoSansAnatolianHieroglyphs-v${finalAttrs.version}";
+    hash = "sha256-OkAVkGpFZolQQs/zArSIxytnvZl7Kh/cwVnrpfB/J/Q=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "sans-anatolian-hieroglyphs";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoSansAnatolianHieroglyphs-v"; };
+
+  meta = {
+    description = "Unmodulated (“sans serif”) design for texts in the historical Middle Eastern Anatolian hieroglyphs script";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Sans+Anatolian+Hieroglyphs";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
