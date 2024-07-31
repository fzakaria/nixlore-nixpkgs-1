From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] noto-serif-test: init at 1.000
Date: Wed, 31 Jul 2024 17:34:12 +0000
Message-ID: <331341.patch.3b785d5955cc@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/3b785d5955cc8565a7f298abc80fa6b29acef3f1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-serif-test/package.nix | 42 +++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-serif-test/package.nix

diff --git a/pkgs/by-name/no/noto-serif-test/package.nix b/pkgs/by-name/no/noto-serif-test/package.nix
new file mode 100644
index 000000000000..777db0987b34
--- /dev/null
+++ b/pkgs/by-name/no/noto-serif-test/package.nix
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
+  pname = "noto-serif-test";
+  version = "1.000";
+
+  strictdeps = true;
+  __structuredattrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "test";
+    tag = "NotoSerifTest-v${finalAttrs.version}";
+    hash = "sha256-21rSz/WbLCP5lNV4ZbNfmjNJ+4QlwnTtQ8H4/EugTa4=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "serif-test";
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
