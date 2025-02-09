From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scanservjs: fix build
Date: Sun, 09 Feb 2025 01:27:30 +0000
Message-ID: <380510.patch.715fe98f0e52@nixpkgs.nixlore.dev>
In-Reply-To: <380510@nixpkgs.nixlore.dev>
References: <380510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380510/commits/715fe98f0e520c9787c2e8a190e4656f05562a56
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scanservjs/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scanservjs/package.nix b/pkgs/by-name/sc/scanservjs/package.nix
index e320392d2f7f..5b80e075398d 100644
--- a/pkgs/by-name/sc/scanservjs/package.nix
+++ b/pkgs/by-name/sc/scanservjs/package.nix
@@ -3,11 +3,14 @@
   fetchFromGitHub,
   buildNpmPackage,
   fetchNpmDeps,
-  nodejs,
+  nodejs_20,
   replaceVars,
 }:
 
 let
+  # Build fails on node 22, presumably because of esm.
+  # https://github.com/NixOS/nixpkgs/issues/371649
+  nodejs = nodejs_20;
   version = "2.27.1";
   src = fetchFromGitHub {
     owner = "sbs20";
