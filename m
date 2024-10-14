From: "Blake Smith" <blakesmith0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotosocial: explicitly build with golang 1.22
Date: Mon, 14 Oct 2024 03:26:37 +0000
Message-ID: <348416.patch.5a4d53a2a529@nixpkgs.nixlore.dev>
In-Reply-To: <348416@nixpkgs.nixlore.dev>
References: <348416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348416/commits/5a4d53a2a529496279c629a713cc3a8dc7914a41
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #348366
---
 pkgs/servers/gotosocial/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/gotosocial/default.nix b/pkgs/servers/gotosocial/default.nix
index 34d9abbbe76d..08130a7b37a1 100644
--- a/pkgs/servers/gotosocial/default.nix
+++ b/pkgs/servers/gotosocial/default.nix
@@ -1,7 +1,7 @@
 { lib
 , fetchurl
 , fetchFromGitHub
-, buildGoModule
+, buildGo122Module
 , nixosTests
 }:
 let
@@ -15,7 +15,7 @@ let
     hash = "sha256-aZQpd5KvoZvXEMVzGbWrtGsc+P1JStjZ6U5mX6q7Vb0=";
   };
 in
-buildGoModule rec {
+buildGo122Module rec {
   inherit version;
   pname = repo;
 
