From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ali: build with Go 1.22 for now
Date: Tue, 05 Nov 2024 19:43:56 +0000
Message-ID: <353895.patch.2245f840869c@nixpkgs.nixlore.dev>
In-Reply-To: <353895@nixpkgs.nixlore.dev>
References: <353895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353895/commits/2245f840869c1c62ac5227a4a8ce758314f68645
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

until the golang.org/x/net dependency gets upgraded in the project

https://hydra.nixos.org/build/275234146/nixlog/3/tail
---
 pkgs/tools/networking/ali/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/ali/default.nix b/pkgs/tools/networking/ali/default.nix
index 3b6fef73595c..44d80f1b7e19 100644
--- a/pkgs/tools/networking/ali/default.nix
+++ b/pkgs/tools/networking/ali/default.nix
@@ -1,9 +1,9 @@
 { lib
-, buildGoModule
+, buildGo122Module
 , fetchFromGitHub
 }:
 
-buildGoModule rec {
+buildGo122Module rec {
   pname = "ali";
   version = "0.7.5";
 
