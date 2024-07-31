From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] noto-sans-adlam: init at 3.002
Date: Wed, 31 Jul 2024 17:34:21 +0000
Message-ID: <331341.patch.8602a95a7679@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/8602a95a7679aa95699c47fd7c931d7d23f687aa
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-sans-adlam/package.nix | 42 +++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-sans-adlam/package.nix

diff --git a/pkgs/by-name/no/noto-sans-adlam/package.nix b/pkgs/by-name/no/noto-sans-adlam/package.nix
new file mode 100644
index 000000000000..1d030c6eb4a8
--- /dev/null
+++ b/pkgs/by-name/no/noto-sans-adlam/package.nix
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
+  pname = "noto-sans-adlam";
+  version = "3.002";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "adlam";
+    tag = "NotoSansAdlam-v${finalAttrs.version}";
+    hash = "sha256-VI5mlCzRHCjzqENwepo3BPCLOzdBPmlBLx8+IyxUNS4=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "sans-adlam";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoSansAdlam-v"; };
+
+  meta = {
+    description = "Joining (cursive) unmodulated (“sans serif”) design for texts in the African Adlam script";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Sans+Adlam";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
