From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] noto-sans-adlam-unjoined: init at 3.003
Date: Wed, 31 Jul 2024 17:34:22 +0000
Message-ID: <331341.patch.b9439f716aec@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/b9439f716aec3def36bc13d7d23c5e5c13e3d34f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../no/noto-sans-adlam-unjoined/package.nix   | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-sans-adlam-unjoined/package.nix

diff --git a/pkgs/by-name/no/noto-sans-adlam-unjoined/package.nix b/pkgs/by-name/no/noto-sans-adlam-unjoined/package.nix
new file mode 100644
index 000000000000..63e749b450b5
--- /dev/null
+++ b/pkgs/by-name/no/noto-sans-adlam-unjoined/package.nix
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
+  pname = "noto-sans-adlam-unjoined";
+  version = "3.003";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "adlam";
+    tag = "NotoSansAdlamUnjoined-v${finalAttrs.version}";
+    hash = "sha256-WcJOhMl+KIXHugvbNILJUhlQW/f3pbqGVO+XCo24ZEw=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "sans-adlam-unjoined";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoSansAdlamUnjoined-v"; };
+
+  meta = {
+    description = "Unjoined unmodulated (“sans serif”) design suitable for headlines and for educational content in the African Adlam script";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Sans+Adlam+Unjoined";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
