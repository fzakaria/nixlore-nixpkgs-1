From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] cargo-tauri_1: init at 1.8.1
Date: Thu, 03 Oct 2024 23:51:38 +0000
Message-ID: <346277.patch.a6e5c11cc455@nixpkgs.nixlore.dev>
In-Reply-To: <346277@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277/commits/a6e5c11cc4558c31f7fc61f4b564ef383051dedc
X-GitHub-Login: getchoo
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
