From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heh: migrate to apple-sdk_11, move to by-name
Date: Wed, 06 Nov 2024 20:29:42 +0000
Message-ID: <354079.patch.4d7cf180006e@nixpkgs.nixlore.dev>
In-Reply-To: <354079@nixpkgs.nixlore.dev>
References: <354079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354079/commits/4d7cf180006e58456d32debfae77045c0102c503
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/heh/default.nix | 33 -----------------------
 pkgs/by-name/he/heh/package.nix           | 29 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 29 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/applications/editors/heh/default.nix
 create mode 100644 pkgs/by-name/he/heh/package.nix

diff --git a/pkgs/applications/editors/heh/default.nix b/pkgs/applications/editors/heh/default.nix
deleted file mode 100644
index f89ee5a76a0a..000000000000
--- a/pkgs/applications/editors/heh/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, darwin
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "heh";
-  version = "0.6.1";
-
-  src = fetchFromGitHub {
-    owner = "ndd7xv";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-eqWBTylvXqGhWdSGHdTM1ZURSD5pkUBoBOvBJ5zmJ7w=";
-  };
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
-    AppKit
-  ]);
-
-  cargoHash = "sha256-rLZgKLL28/ZrXzHVI6m4YeV2mk4E9W58HjTzRl2bMOw=";
-
-  meta = with lib; {
-    description = "Cross-platform terminal UI used for modifying file data in hex or ASCII";
-    homepage = "https://github.com/ndd7xv/heh";
-    changelog = "https://github.com/ndd7xv/heh/releases/tag/${src.rev}";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ piturnah ];
-    mainProgram = "heh";
-  };
-}
diff --git a/pkgs/by-name/he/heh/package.nix b/pkgs/by-name/he/heh/package.nix
new file mode 100644
index 000000000000..0817f2173961
--- /dev/null
+++ b/pkgs/by-name/he/heh/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "heh";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "ndd7xv";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-eqWBTylvXqGhWdSGHdTM1ZURSD5pkUBoBOvBJ5zmJ7w=";
+  };
+
+  cargoHash = "sha256-rLZgKLL28/ZrXzHVI6m4YeV2mk4E9W58HjTzRl2bMOw=";
+
+  meta = with lib; {
+    description = "Cross-platform terminal UI used for modifying file data in hex or ASCII";
+    homepage = "https://github.com/ndd7xv/heh";
+    changelog = "https://github.com/ndd7xv/heh/releases/tag/${src.rev}";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ piturnah ];
+    mainProgram = "heh";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a166b3ed1e52..16fa939f9162 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1770,8 +1770,6 @@ with pkgs;
 
   headset-charge-indicator = callPackage ../tools/audio/headset-charge-indicator { };
 
-  heh = callPackage ../applications/editors/heh { };
-
   hexdiff = callPackage ../tools/misc/hexdiff { };
 
   hexo-cli = callPackage ../development/tools/hexo-cli { };
