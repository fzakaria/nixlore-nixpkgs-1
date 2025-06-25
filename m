From: "Andrei Mikhailov" <amkhlv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] winterreise: init at 2.1
Date: Wed, 25 Jun 2025 00:56:50 +0000
Message-ID: <419741.patch.7b7539257072@nixpkgs.nixlore.dev>
In-Reply-To: <419741@nixpkgs.nixlore.dev>
References: <419741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419741/commits/7b75392570724ef87a18ad2bf2b73e58fbe85988
X-GitHub-Login: amkhlv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

co-authored with Acid-Bong
---
 pkgs/by-name/wi/winterreise/package.nix | 54 +++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/wi/winterreise/package.nix

diff --git a/pkgs/by-name/wi/winterreise/package.nix b/pkgs/by-name/wi/winterreise/package.nix
new file mode 100644
index 000000000000..79b5cb1e9140
--- /dev/null
+++ b/pkgs/by-name/wi/winterreise/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  glib,
+  gdk-pixbuf,
+  cairo,
+  pango,
+  atk,
+  gtk3,
+  zlib,
+  libxcb,
+  pkg-config,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "winterreise";
+  version = "2.1";
+
+  src = fetchFromGitHub {
+    owner = "amkhlv";
+    repo = "winterreise";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fYrcA5sNNiyMroZJ5WQjhx0eyXVn1LUiyLocL6xnzhQ=";
+  };
+
+  buildInputs = [
+    glib
+    gdk-pixbuf
+    cairo
+    pango
+    atk
+    gtk3
+    zlib
+    libxcb
+  ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-hu/5YYnD+gEI2fmm1x5FMMv1+INHA02+tkt1YxAhtJ8=";
+
+  meta = {
+    description = "Keyboard navigation and window tiling for X11 Linux desktop";
+    homepage = "https://github.com/amkhlv/winterreise";
+    maintainers = with lib.maintainers; [
+      amkhlv
+    ];
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [
+      gpl3Only
+    ];
+  };
+})
