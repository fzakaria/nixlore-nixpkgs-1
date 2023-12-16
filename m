From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] ssh3: use `nixosTests.ssh3` as a basic test
Date: Sat, 16 Dec 2023 11:33:27 +0000
Message-ID: <274704.patch.fb47bb5cfe80@nixpkgs.nixlore.dev>
In-Reply-To: <274704@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704/commits/fb47bb5cfe804282f253b89ea291de8aec9435b8
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps to ensure that `ssh3` works across upgrades.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/by-name/ss/ssh3/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ss/ssh3/package.nix b/pkgs/by-name/ss/ssh3/package.nix
index 672690b3ffb8..1533549ba528 100644
--- a/pkgs/by-name/ss/ssh3/package.nix
+++ b/pkgs/by-name/ss/ssh3/package.nix
@@ -2,6 +2,7 @@
 , buildGoModule
 , fetchFromGitHub
 , libxcrypt
+, nixosTests
 }:
 
 buildGoModule rec {
@@ -23,6 +24,10 @@ buildGoModule rec {
 
   ldflags = [ "-s" "-w" ];
 
+  passthru.tests = {
+    inherit (nixosTests) ssh3;
+  };
+
   meta = with lib; {
     description = "Revisit of the SSH protocol using QUIC + TLS 1.3 and HTTP authorization";
     homepage = "https://github.com/francoismichel/ssh3";
