From: "Sam Willcocks" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bark: nixfmt
Date: Thu, 05 Sep 2024 23:24:01 +0000
Message-ID: <339928.patch.155313092084@nixpkgs.nixlore.dev>
In-Reply-To: <339928@nixpkgs.nixlore.dev>
References: <339928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339928/commits/1553130920840a3af728529ac9f9d548daefc9cd
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bark/package.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ba/bark/package.nix b/pkgs/by-name/ba/bark/package.nix
index 67dadd7660d7..37c675df1b35 100644
--- a/pkgs/by-name/ba/bark/package.nix
+++ b/pkgs/by-name/ba/bark/package.nix
@@ -1,9 +1,10 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, alsa-lib
-, speexdsp
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  alsa-lib,
+  speexdsp,
 }:
 rustPlatform.buildRustPackage {
   pname = "bark";
@@ -15,8 +16,11 @@ rustPlatform.buildRustPackage {
     hash = "sha256-sGroae6uJhB9UIpFmvt520Zs9k0ir7H8pGkhKJmVWek=";
   };
   useFetchCargoVendor = true;
-  cargoHash = "sha256-WqJZoYpOQQGJGvND2R1o2nvK5P24z7YeJ9i26mai45M=";
-  buildInputs = [ alsa-lib speexdsp ];
+  cargoHash = "sha256-OjlVn4fvKPm3UfqhKkv7cDuvK4mcLcQXPNPK+WScrMc=";
+  buildInputs = [
+    alsa-lib
+    speexdsp
+  ];
   nativeBuildInputs = [ pkg-config ];
 
   meta = {
@@ -28,4 +32,3 @@ rustPlatform.buildRustPackage {
     mainProgram = "bark";
   };
 }
-
