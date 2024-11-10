From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] cargo-tauri_1: init at 1.8.1
Date: Sun, 10 Nov 2024 20:44:21 +0000
Message-ID: <355062.patch.7cefe3396ca6@nixpkgs.nixlore.dev>
In-Reply-To: <355062@nixpkgs.nixlore.dev>
References: <355062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355062/commits/7cefe3396ca6f9b109763503ce2868ca87fe60af
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A transitional package until more projects move to Tauri v2
---
 pkgs/by-name/ca/cargo-tauri_1/package.nix | 62 +++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-tauri_1/package.nix

diff --git a/pkgs/by-name/ca/cargo-tauri_1/package.nix b/pkgs/by-name/ca/cargo-tauri_1/package.nix
new file mode 100644
index 000000000000..7ee93d6642cc
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-tauri_1/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  cargo-tauri,
+  cargo-tauri_1,
+  gtk3,
+  libsoup,
+  openssl,
+  webkitgtk_4_0,
+}:
+
+cargo-tauri.overrideAttrs (
+  newAttrs: oldAttrs: {
+    version = "1.8.1";
+
+    src = fetchFromGitHub {
+      owner = "tauri-apps";
+      repo = "tauri";
+      rev = "tauri-v${newAttrs.version}";
+      hash = "sha256-z8dfiLghN6m95PLCMDgpBMNo+YEvvsGN9F101fAcVF4=";
+    };
+
+    # Manually specify the sourceRoot since this crate depends on other crates in the workspace. Relevant info at
+    # https://discourse.nixos.org/t/difficulty-using-buildrustpackage-with-a-src-containing-multiple-cargo-workspaces/10202
+    sourceRoot = "${newAttrs.src.name}/tooling/cli";
+
+    cargoDeps = rustPlatform.fetchCargoTarball {
+      inherit (newAttrs)
+        pname
+        version
+        src
+        sourceRoot
+        ;
+      hash = "sha256-OIXC4kwGIemIL8KaqK5SUDZZrOX3PX0w3h9bNiM/pCw=";
+    };
+
+    buildInputs =
+      [ openssl ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        gtk3
+        libsoup
+        webkitgtk_4_0
+      ];
+
+    passthru = {
+      hook = cargo-tauri.hook.override { cargo-tauri = cargo-tauri_1; };
+    };
+
+    meta = {
+      inherit (oldAttrs.meta)
+        description
+        homepage
+        changelog
+        license
+        maintainers
+        mainProgram
+        ;
+    };
+  }
+)
