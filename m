From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] noto-sans-symbols2: init at 2.008
Date: Wed, 31 Jul 2024 17:34:19 +0000
Message-ID: <331341.patch.3298a29ba72b@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/3298a29ba72b95d638d50f7acbcd84bb3d264a8d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/no/noto-sans-symbols2/package.nix | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-sans-symbols2/package.nix

diff --git a/pkgs/by-name/no/noto-sans-symbols2/package.nix b/pkgs/by-name/no/noto-sans-symbols2/package.nix
new file mode 100644
index 000000000000..04e46a809b3d
--- /dev/null
+++ b/pkgs/by-name/no/noto-sans-symbols2/package.nix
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
+  pname = "noto-sans-symbols2";
+  version = "2.008";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "symbols";
+    tag = "NotoSansSymbols2-v${finalAttrs.version}";
+    hash = "sha256-ujZ3IJrWmkxKcmVl1FZuMF5ovbMkd2wcGU6DuJTo7Eg=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "sans-symbols2";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoSansSymbols2-v"; };
+
+  meta = {
+    description = "Unmodulated (“sans serif”) design for texts in Symbols and in Emoji symbols";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Sans+Symbols+2";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
