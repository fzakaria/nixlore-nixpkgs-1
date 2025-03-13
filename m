From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doggo: make completion generation platform-dependant
Date: Thu, 13 Mar 2025 18:23:47 +0000
Message-ID: <389583.patch.07669145c2ee@nixpkgs.nixlore.dev>
In-Reply-To: <389583@nixpkgs.nixlore.dev>
References: <389583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389583/commits/07669145c2ee1743b4551aceb9550c6a0df33cc8
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doggo/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/doggo/package.nix b/pkgs/by-name/do/doggo/package.nix
index 1a7d51e2c935..27fee11d3874 100644
--- a/pkgs/by-name/do/doggo/package.nix
+++ b/pkgs/by-name/do/doggo/package.nix
@@ -1,9 +1,10 @@
 {
+  lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
   nix-update-script,
-  lib,
 }:
 
 buildGoModule rec {
@@ -26,7 +27,7 @@ buildGoModule rec {
     "-X main.buildVersion=v${version}"
   ];
 
-  postInstall = ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd doggo \
       --bash <($out/bin/doggo completions bash) \
       --fish <($out/bin/doggo completions fish) \
