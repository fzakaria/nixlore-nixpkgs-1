From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] noto-znamenny-musical-notation: init 1.003
Date: Wed, 31 Jul 2024 17:34:16 +0000
Message-ID: <331341.patch.a93e76826d2a@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/a93e76826d2a773b0467f519472e6bb05739d8b6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-znamenny-musical-notation/package.nix

diff --git a/pkgs/by-name/no/noto-znamenny-musical-notation/package.nix b/pkgs/by-name/no/noto-znamenny-musical-notation/package.nix
new file mode 100644
index 000000000000..961862b49ed8
--- /dev/null
+++ b/pkgs/by-name/no/noto-znamenny-musical-notation/package.nix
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
+  pname = "noto-znamenny-musical-notation";
+  version = "1.003";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "znamenny";
+    tag = "NotoZnamennyMusicalNotation-v${finalAttrs.version}";
+    hash = "sha256-hoe4KocblsEIP59lR+sntZMddMkor8gQAe2ZmKYpvPM=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "znamenny";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoZnamennyMusicalNotation-v"; };
+
+  meta = {
+    description = "Font that contains symbols for the Znamenny Chant musical notation";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Znamenny+Musical+Notation";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
