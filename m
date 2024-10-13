From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] felix-fm: 2.13.0 -> 2.14.0
Date: Sun, 13 Oct 2024 21:20:08 +0000
Message-ID: <348355.patch.c4c40cd72ace@nixpkgs.nixlore.dev>
In-Reply-To: <348355@nixpkgs.nixlore.dev>
References: <348355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348355/commits/c4c40cd72ace233437539581a21eb9bc471a538d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kyoheiu/felix/compare/refs/tags/v2.13.0...v2.14.0

Changelog: https://github.com/kyoheiu/felix/blob/v2.14.0/CHANGELOG.md
---
 pkgs/by-name/fe/felix-fm/package.nix | 39 +++++++++++-----------------
 1 file changed, 15 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/fe/felix-fm/package.nix b/pkgs/by-name/fe/felix-fm/package.nix
index 7b938a93c01d..ff704f6d27cb 100644
--- a/pkgs/by-name/fe/felix-fm/package.nix
+++ b/pkgs/by-name/fe/felix-fm/package.nix
@@ -1,37 +1,28 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, fetchpatch2
-, pkg-config
-, bzip2
-, libgit2
-, nix-update-script
-, zlib
-, zstd
-, zoxide
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  bzip2,
+  libgit2,
+  nix-update-script,
+  zlib,
+  zstd,
+  zoxide,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "felix";
-  version = "2.13.0";
+  version = "2.14.0";
 
   src = fetchFromGitHub {
     owner = "kyoheiu";
     repo = "felix";
-    rev = "v${version}";
-    hash = "sha256-7KuL3YkKhjcZSMSipbNITaA9/MGo54f3lz3fVOgy52s=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-PcC0lZ41qTVE4V3VdwBq83qYfEJO3RJouuS2+bpcBfo=";
   };
 
-  cargoPatches = [
-    # https://github.com/kyoheiu/felix/pull/292
-    (fetchpatch2 {
-      name = "update-cargo.lock-for-2.13.0.patch";
-      url = "https://github.com/kyoheiu/felix/commit/5085b147103878ee8138d4fcf7b204223ba2c3eb.patch";
-      hash = "sha256-7Bga9hcJCXExA/jnrR/HuZgOOVBbWs1tdTwxldcvdU8=";
-    })
-  ];
-
-  cargoHash = "sha256-FX3AsahU5ZLMuylwo1jihP9G4Dw1SFv1oMXcuOqDTF8=";
+  cargoHash = "sha256-4tvk7H2CrTx9m1f0PLnNv+LWg6oIGTUfirRhIaz2lHo=";
 
   nativeBuildInputs = [ pkg-config ];
 
