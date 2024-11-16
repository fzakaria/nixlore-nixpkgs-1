From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.wandb: fix building on x86_64-darwin
Date: Sat, 16 Nov 2024 04:29:29 +0000
Message-ID: <356355.patch.4b49bf8d3e0d@nixpkgs.nixlore.dev>
In-Reply-To: <356355@nixpkgs.nixlore.dev>
References: <356355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356355/commits/4b49bf8d3e0d1951a4528031737ff47614a4c950
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/278208837
---
 pkgs/development/python-modules/wandb/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 6967bfca9bc8..321b42e7abfb 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  apple-sdk_11,
   fetchFromGitHub,
 
   ## wandb-core
@@ -178,6 +179,8 @@ buildPythonPackage rec {
     hatchling
   ];
 
+  buildInputs = lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11;
+
   dependencies =
     [
       click
