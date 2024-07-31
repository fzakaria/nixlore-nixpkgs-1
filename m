From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] noto-sans-mongolian: init at 3.002
Date: Wed, 31 Jul 2024 17:34:15 +0000
Message-ID: <331341.patch.928b4cdfaa53@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/928b4cdfaa530f6b0ef39eea2ae5ed7aac94b0cd
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../no/noto-sans-mongolian/package.nix        | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-sans-mongolian/package.nix

diff --git a/pkgs/by-name/no/noto-sans-mongolian/package.nix b/pkgs/by-name/no/noto-sans-mongolian/package.nix
new file mode 100644
index 000000000000..8dbf90e4e820
--- /dev/null
+++ b/pkgs/by-name/no/noto-sans-mongolian/package.nix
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
+  pname = "noto-sans-mongolian";
+  version = "3.002";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "mongolian";
+    tag = "NotoSansMongolian-v${finalAttrs.version}";
+    hash = "sha256-YJ9p+/EBEtKmoF6h2RRyDBhAYJYWHomIxO2cvgzEwBc=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "sans-mongolian";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoSansMongolian-v"; };
+
+  meta = {
+    description = "Unmodulated (“sans serif”) design for texts in the Central Asian Mongolian script";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Sans+Mongolian";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
