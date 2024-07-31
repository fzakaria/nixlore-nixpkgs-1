From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] noto-sans-test: init at 1.002
Date: Wed, 31 Jul 2024 17:34:11 +0000
Message-ID: <331341.patch.d4c09fe1765e@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/d4c09fe1765e8d845438681b3e2cc0d47cb88a75
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-sans-test/package.nix | 42 ++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-sans-test/package.nix

diff --git a/pkgs/by-name/no/noto-sans-test/package.nix b/pkgs/by-name/no/noto-sans-test/package.nix
new file mode 100644
index 000000000000..a1837a0ecf82
--- /dev/null
+++ b/pkgs/by-name/no/noto-sans-test/package.nix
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
+  pname = "noto-sans-test";
+  version = "1.002";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "test";
+    tag = "NotoSansTest-v${finalAttrs.version}";
+    hash = "sha256-PoDF3XVqA5cy1Mcqbj+Grj58G/VTqEYMRuIYnbRumiY=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "sans-test";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoSansTest-v"; };
+
+  meta = {
+    description = "Testing font for notofonts";
+    homepage = "https://github.com/notofonts/test";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
