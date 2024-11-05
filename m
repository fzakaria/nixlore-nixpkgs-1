From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] peroxide: build with Go 1.22 for now
Date: Tue, 05 Nov 2024 19:43:55 +0000
Message-ID: <353895.patch.86ef64265ae8@nixpkgs.nixlore.dev>
In-Reply-To: <353895@nixpkgs.nixlore.dev>
References: <353895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353895/commits/86ef64265ae8307580a89c06e48af2336324dc59
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

until the golang.org/x/net dependency gets upgraded in the project

https://hydra.nixos.org/build/276206869/nixlog/1/tail
---
 pkgs/applications/networking/peroxide/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/peroxide/default.nix b/pkgs/applications/networking/peroxide/default.nix
index 6e8537275f05..1275329bcf65 100644
--- a/pkgs/applications/networking/peroxide/default.nix
+++ b/pkgs/applications/networking/peroxide/default.nix
@@ -1,10 +1,10 @@
 { lib
-, buildGoModule
+, buildGo122Module
 , fetchFromGitHub
 , nixosTests
 }:
 
-buildGoModule rec {
+buildGo122Module rec {
   pname = "peroxide";
   version = "0.5.0";
 
