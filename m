From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] noto-music: init at 2.003-unstable-2025-06-18
Date: Wed, 31 Jul 2024 17:34:17 +0000
Message-ID: <331341.patch.0c48cf9b3e32@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341/commits/0c48cf9b3e3243b3d848a1d561cb2e5edf713c9b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-music/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-music/package.nix

diff --git a/pkgs/by-name/no/noto-music/package.nix b/pkgs/by-name/no/noto-music/package.nix
new file mode 100644
index 000000000000..fab804152db0
--- /dev/null
+++ b/pkgs/by-name/no/noto-music/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  notobuilder,
+  installFonts,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "noto-music";
+  version = "2.003-unstable-2025-06-18";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "notofonts";
+    repo = "music";
+    # Current release fails building
+    rev = "81817dc4bb0c359588e2f370a8182ea028cbc500";
+    hash = "sha256-o1ugoCy1uAGErjPAZqEasiQW9wY3UwPZCOjO/l35C7w=";
+  };
+
+  env.GITHUB_REF = finalAttrs.src.rev;
+
+  nativeBuildInputs = [
+    notobuilder
+    installFonts
+  ];
+
+  fontName = "music";
+
+  meta = {
+    description = "Font that contains symbols for the modern, Byzantine and Greek musical notations";
+    homepage = "https://fonts.google.com/noto/specimen/Noto+Music";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jopejoe1 ];
+  };
+})
