From: "daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] adbtuifm: remove android-tools build input
Date: Sat, 20 Apr 2024 08:54:56 +0000
Message-ID: <305495.patch.6f257b6d5ab1@nixpkgs.nixlore.dev>
In-Reply-To: <305495@nixpkgs.nixlore.dev>
References: <305495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305495/commits/6f257b6d5ab1545713301cd215c3a57a41facbdf
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The android-tools package requires additional configuration, which
cannot be provided in this package
---
 pkgs/by-name/ad/adbtuifm/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ad/adbtuifm/package.nix b/pkgs/by-name/ad/adbtuifm/package.nix
index 7d7630e302f9..e13ecdc0a42c 100644
--- a/pkgs/by-name/ad/adbtuifm/package.nix
+++ b/pkgs/by-name/ad/adbtuifm/package.nix
@@ -1,7 +1,6 @@
 {
   buildGoModule,
   fetchFromGitHub,
-  android-tools,
   lib,
 }:
 buildGoModule rec {
@@ -14,9 +13,6 @@ buildGoModule rec {
     hash = "sha256-TK93O9XwMrsrQT3EG0969HYMtYkK0a4PzG9FSTqHxAY=";
   };
   vendorHash = "sha256-voVoowjM90OGWXF4REEevO8XEzT7azRYiDay4bnGBks=";
-  buildInputs = [
-    android-tools
-  ];
   meta = with lib; {
     description = "adbtuifm is a TUI-based file manager for the Android Debug Bridge, to make transfers between the device and client easier";
     homepage = "https://github.com/darkhz/adbtuifm";
