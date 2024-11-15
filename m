From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ghq: add updateScript
Date: Fri, 15 Nov 2024 18:20:06 +0000
Message-ID: <356244.patch.e250f56a19f1@nixpkgs.nixlore.dev>
In-Reply-To: <356244@nixpkgs.nixlore.dev>
References: <356244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356244/commits/e250f56a19f1c6615b17f9c5b9cce550b7af2d44
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghq/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghq/package.nix b/pkgs/by-name/gh/ghq/package.nix
index c9fae1a4f99e..11e328d549bd 100644
--- a/pkgs/by-name/gh/ghq/package.nix
+++ b/pkgs/by-name/gh/ghq/package.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, ghq }:
+{ lib, buildGoModule, fetchFromGitHub, testers, nix-update-script, ghq }:
 
 buildGoModule rec {
   pname = "ghq";
@@ -28,6 +28,7 @@ buildGoModule rec {
     tests.version = testers.testVersion {
       package = ghq;
     };
+    updateScript = nix-update-script { };
   };
 
   meta = {
