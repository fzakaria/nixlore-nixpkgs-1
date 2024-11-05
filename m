From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] bettercap: build with Go 1.22 for now
Date: Tue, 05 Nov 2024 19:43:59 +0000
Message-ID: <353895.patch.a4e4e65330af@nixpkgs.nixlore.dev>
In-Reply-To: <353895@nixpkgs.nixlore.dev>
References: <353895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353895/commits/a4e4e65330afb2ecd77d46b13986b0df9513dce5
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

until the golang.org/x/net dependency gets upgraded in the project

https://hydra.nixos.org/build/276197637/nixlog/1/tail
---
 pkgs/tools/security/bettercap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/bettercap/default.nix b/pkgs/tools/security/bettercap/default.nix
index 5594bc106beb..ebd49d4a12cb 100644
--- a/pkgs/tools/security/bettercap/default.nix
+++ b/pkgs/tools/security/bettercap/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv
-, buildGoModule
+, buildGo122Module
 , fetchFromGitHub
 , pkg-config
 , libpcap
@@ -8,7 +8,7 @@
 , libusb1
 }:
 
-buildGoModule rec {
+buildGo122Module rec {
   pname = "bettercap";
   version = "2.32.0";
 
