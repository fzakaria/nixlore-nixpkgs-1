From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] libppd: init at 2.1b1
Date: Wed, 22 May 2024 17:58:37 +0000
Message-ID: <313745.patch.8bbfe78c1842@nixpkgs.nixlore.dev>
In-Reply-To: <313745@nixpkgs.nixlore.dev>
References: <313745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313745/commits/8bbfe78c1842b140284cc43f7efee6e1bf659f6f
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libppd/package.nix | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/li/libppd/package.nix

diff --git a/pkgs/by-name/li/libppd/package.nix b/pkgs/by-name/li/libppd/package.nix
new file mode 100644
index 000000000000..b7dcb556fbf8
--- /dev/null
+++ b/pkgs/by-name/li/libppd/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pappl,
+  pkg-config,
+  cups,
+  cups-filters2,
+  ghostscript,
+  poppler_utils,
+  mupdf,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libppd";
+  version = "2.1b1";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "libppd";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-EEUFxot77PgjIXw2YsZrePMt3fiYGiqjNyuB7QWpt9o=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    cups.dev
+    ghostscript
+    poppler_utils
+    mupdf.bin
+  ];
+  buildInputs = [
+    cups
+    cups-filters2
+    ghostscript
+    poppler_utils
+    mupdf.bin
+  ];
+})
