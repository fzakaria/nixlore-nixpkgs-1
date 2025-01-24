From: "PixelSergey" <sergey.ichtchenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unstoppable-swap: init at version 1.0.0-rc.12
Date: Fri, 24 Jan 2025 00:19:41 +0000
Message-ID: <376263.patch.6cb758e70e8f@nixpkgs.nixlore.dev>
In-Reply-To: <376263@nixpkgs.nixlore.dev>
References: <376263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376263/commits/6cb758e70e8f69701bd2554746961384fe3741b8
X-GitHub-Login: PixelSergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unstoppable-swap/package.nix | 44 ++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/un/unstoppable-swap/package.nix

diff --git a/pkgs/by-name/un/unstoppable-swap/package.nix b/pkgs/by-name/un/unstoppable-swap/package.nix
new file mode 100644
index 000000000000..8c026eca3504
--- /dev/null
+++ b/pkgs/by-name/un/unstoppable-swap/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  glib,
+  gtk3,
+  gobject-introspection,
+  libsoup_2_4,
+  webkitgtk_4_1,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "unstoppable-swap";
+  version = "1.0.0-rc.12";
+  useFetchCargoVendor = true;
+  nativeBuildInputs = [
+    pkg-config
+    gobject-introspection
+  ];
+  buildInputs = [
+    glib
+    gtk3
+    libsoup_2_4
+    webkitgtk_4_1
+  ];
+
+  src = fetchFromGitHub {
+    owner = "UnstoppableSwap";
+    repo = "core";
+    rev = "${version}";
+    hash = "sha256-KOtBw0LIPvQ4mnasq0lwpzaWGrA6QCTu/9MugwD969A=";
+  };
+
+  cargoHash = "sha256-3oJg6OoIVM9cUH+rH6vg9syqIFwAAfuWw9t44VApjOE=";
+
+  meta = {
+    description = "Bitcoin–Monero Cross-chain Atomic Swap (+ GUI)";
+    homepage = "https://github.com/UnstoppableSwap/core";
+    license = lib.licenses.gpl3;
+    mainProgram = "swap";
+    maintainers = with lib.maintainers; [ pixelsergey ];
+  };
+}
