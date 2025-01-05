From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] finalcut: init at 0.9.1
Date: Sun, 05 Jan 2025 14:21:13 +0000
Message-ID: <371143.patch.072cf6784aef@nixpkgs.nixlore.dev>
In-Reply-To: <371143@nixpkgs.nixlore.dev>
References: <371143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371143/commits/072cf6784aef934dfe5f433b81f4654f0340f368
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finalcut/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/fi/finalcut/package.nix

diff --git a/pkgs/by-name/fi/finalcut/package.nix b/pkgs/by-name/fi/finalcut/package.nix
new file mode 100644
index 000000000000..361eacdeed46
--- /dev/null
+++ b/pkgs/by-name/fi/finalcut/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  autoconf-archive,
+  ncurses,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "finalcut";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "gansm";
+    repo = "finalcut";
+    tag = finalAttrs.version;
+    hash = "sha256-iKLE4UMDbnsKYEjQHlF+xyZSBke1EZSVJiabbKRkzhg=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+    pkg-config
+  ];
+
+  buildInputs = [ ncurses ];
+
+  meta = {
+    description = "Text-based widget toolkit";
+    homepage = "https://github.com/gansm/finalcut";
+    changelog = "https://github.com/gansm/finalcut/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.unix;
+  };
+})
