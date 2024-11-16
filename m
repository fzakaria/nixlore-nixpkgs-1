From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.wandb: fix building on x86_64-darwin
Date: Sat, 16 Nov 2024 21:07:18 +0000
Message-ID: <356567.patch.535362735ba9@nixpkgs.nixlore.dev>
In-Reply-To: <356567@nixpkgs.nixlore.dev>
References: <356567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356567/commits/535362735ba918dab2277dcf96f6df2db3e75cd2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/278208837
(cherry picked from commit 4b49bf8d3e0d1951a4528031737ff47614a4c950)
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
