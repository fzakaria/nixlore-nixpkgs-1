From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] devdash: build with Go 1.22 for now
Date: Tue, 05 Nov 2024 19:43:58 +0000
Message-ID: <353895.patch.7545cec01f6d@nixpkgs.nixlore.dev>
In-Reply-To: <353895@nixpkgs.nixlore.dev>
References: <353895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353895/commits/7545cec01f6dac13768236e107de88fd445343ca
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

until the golang.org/x/net dependency gets upgraded in the project

https://hydra.nixos.org/build/276183909/nixlog/1/tail
---
 pkgs/by-name/de/devdash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/devdash/package.nix b/pkgs/by-name/de/devdash/package.nix
index 210a016277f6..a694da0c8029 100644
--- a/pkgs/by-name/de/devdash/package.nix
+++ b/pkgs/by-name/de/devdash/package.nix
@@ -1,12 +1,12 @@
 {
   lib
-, buildGoModule
+, buildGo122Module
 , fetchFromGitHub
 , nix-update-script
 , coreutils
 }:
 
-buildGoModule rec {
+buildGo122Module rec {
   pname = "devdash";
   version = "0.5.0";
 
