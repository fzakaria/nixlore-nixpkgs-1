From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] noto-serif-ahom: init at 2.007s
Date: Wed, 31 Jul 2024 17:34:23 +0000
Message-ID: <331341.patch.8caca18cae7e@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/8caca18cae7e6b6cd215e127b28c552a2208ae8e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-serif-ahom/package.nix | 42 +++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-serif-ahom/package.nix

diff --git a/pkgs/by-name/no/noto-serif-ahom/package.nix b/pkgs/by-name/no/noto-serif-ahom/package.nix
new file mode 100644
index 000000000000..52d858405d31
--- /dev/null
+++ b/pkgs/by-name/no/noto-serif-ahom/package.nix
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
+  pname = "noto-serif-ahom";
+  version = "2.007";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "ahom";
+    tag = "NotoSerifAhom-v${finalAttrs.version}";
+    hash = "sha256-H9wHSAJPumoX7GK4bKDzDg/AJHkGX38FJTTRxcUXHE0=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "serif-ahom";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "NotoSerifAhom-v"; };
+
+  meta = {
+    description = "Modulated (“serif”) design for texts in the Southeast Asian Ahom script";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Serif+Ahom";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
