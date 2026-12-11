From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordcraft: 0.19.1 -> 0.21.0
Date: Fri, 11 Dec 2026 11:48:30 +0000
Message-ID: <600749.patch.f635c0331965@nixpkgs.nixlore.dev>
In-Reply-To: <600749@nixpkgs.nixlore.dev>
References: <600749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600749/commits/f635c03319655834a4a68d174d8f1b17bac43d4b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/storytold/wordcraft/releases/tag/v0.21.0
---
 pkgs/by-name/wo/wordcraft/package.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wo/wordcraft/package.nix b/pkgs/by-name/wo/wordcraft/package.nix
index c4eb71cc9ab7..bb100f1cea84 100644
--- a/pkgs/by-name/wo/wordcraft/package.nix
+++ b/pkgs/by-name/wo/wordcraft/package.nix
@@ -36,10 +36,20 @@ let
     vulkan-loader
     dbus
   ];
+
+  # harfbuzz-subset-sys compiles HarfBuzz from `../../src` (the repo root, two
+  # levels above the crate), but cargo vendor only copies the crate directory.
+  # Keep this in sync with the harfbuzz rev in Cargo.lock.
+  harfbuzzSrc = fetchFromGitHub {
+    owner = "storytold";
+    repo = "harfbuzz";
+    rev = "f32ed1e548eaa8852bff47e49a90629a013a2faa";
+    hash = "sha256-PlEbAy24wV10hgRVj5hNVA+x9f6nR6ltWKOPC2LTDZw=";
+  };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wordcraft";
-  version = "0.19.1";
+  version = "0.21.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,13 +65,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "wordcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3WNMejMynXJE6fDwZvVeYX43/bhpYUmTSE5t5ugbODI=";
+    hash = "sha256-Qos4vrmK4DX8ZWrdjS/Y64/DbUxWjj3WgOE62qlUkg8=";
   };
 
-  cargoHash = "sha256-L/BZueDHcwEeEzmbqC+Ekk1bWTrLGrKueIin4/OeoY4=";
+  cargoHash = "sha256-a58tG5ymz3kNeEwjGXchuc43pWskIN+MD/ToOCoy9Rw=";
 
   postPatch = ''
-    sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
+    # [[patch.unused]] entries in Cargo.toml (egui forks, hayro) break cargo --offline in the sandbox.
+    sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider|hayro) = /d' Cargo.toml
+
+    # The vendored harfbuzz-subset-sys compiles HarfBuzz from `../../src`; give it
+    # the source tree that cargo vendor does not copy.
+    cp -R ${harfbuzzSrc}/src "$cargoDepsCopy/src"
 
     # No upstream opt-out yet: https://github.com/storytold/craft-libs/issues/492
     substituteInPlace apps/wordcraft/src/main.rs \
