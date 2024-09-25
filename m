From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resticprofile: use buildGo123Module
Date: Wed, 25 Sep 2024 15:03:55 +0000
Message-ID: <344453.patch.64a2b735c6bb@nixpkgs.nixlore.dev>
In-Reply-To: <344453@nixpkgs.nixlore.dev>
References: <344453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344453/commits/64a2b735c6bbbddf857dcd735dd999870894ec20
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resticprofile/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/re/resticprofile/package.nix b/pkgs/by-name/re/resticprofile/package.nix
index f052c2ba34b3..fb814cdf392c 100644
--- a/pkgs/by-name/re/resticprofile/package.nix
+++ b/pkgs/by-name/re/resticprofile/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
-  go_1_23,
-  buildGoModule,
+  buildGo123Module,
   fetchFromGitHub,
   installShellFiles,
   restic,
@@ -10,11 +9,7 @@
   resticprofile,
 }:
 
-let
-  # can be removed when the default go version is at least 1.23
-  buildGoModule' = buildGoModule.override { go = go_1_23; };
-in
-buildGoModule' rec {
+buildGo123Module rec {
   pname = "resticprofile";
   version = "0.28.0";
 
