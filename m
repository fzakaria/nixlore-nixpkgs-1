From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] honeytrap: build with Go 1.22 for now
Date: Tue, 05 Nov 2024 19:43:57 +0000
Message-ID: <353895.patch.7136dc687017@nixpkgs.nixlore.dev>
In-Reply-To: <353895@nixpkgs.nixlore.dev>
References: <353895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353895/commits/7136dc6870175f6d0745a7e5a8d8e7a7cb01ba7b
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

until the golang.org/x/net dependency gets upgraded in the project

https://hydra.nixos.org/build/276117884/nixlog/1/tail
---
 pkgs/tools/security/honeytrap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/honeytrap/default.nix b/pkgs/tools/security/honeytrap/default.nix
index 3e311c576864..8f83e120fdd9 100644
--- a/pkgs/tools/security/honeytrap/default.nix
+++ b/pkgs/tools/security/honeytrap/default.nix
@@ -1,8 +1,8 @@
 { lib
-, buildGoModule
+, buildGo122Module
 , fetchFromGitHub
 }:
-buildGoModule {
+buildGo122Module {
   pname = "honeytrap";
   version = "unstable-2021-12-20";
 
