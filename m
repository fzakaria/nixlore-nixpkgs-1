From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "intiface-central: pin to flutter v3.19"
Date: Wed, 22 May 2024 15:42:00 +0000
Message-ID: <313711.patch.fb9685f62d20@nixpkgs.nixlore.dev>
In-Reply-To: <313711@nixpkgs.nixlore.dev>
References: <313711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313711/commits/fb9685f62d20b8a1f9c3fa0d9d762c6f15eedd09
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1e29d92b1eda113d80a15934052ebe138ba35296.
---
 pkgs/by-name/in/intiface-central/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intiface-central/package.nix b/pkgs/by-name/in/intiface-central/package.nix
index 6424f523b3b9..1c974a385b35 100644
--- a/pkgs/by-name/in/intiface-central/package.nix
+++ b/pkgs/by-name/in/intiface-central/package.nix
@@ -1,6 +1,6 @@
 { lib
 , fetchFromGitHub
-, flutterPackages
+, flutter
 , corrosion
 , rustPlatform
 , cargo
@@ -9,7 +9,7 @@
 , copyDesktopItems
 , makeDesktopItem
 }:
-flutterPackages.v3_19.buildFlutterApplication rec {
+flutter.buildFlutterApplication rec {
   pname = "intiface-central";
   version = "2.5.6";
   src = fetchFromGitHub {
