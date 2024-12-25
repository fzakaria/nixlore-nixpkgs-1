From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agebox: move to buildGoModule
Date: Wed, 25 Dec 2024 08:18:58 +0000
Message-ID: <368080.patch.be7d82397e53@nixpkgs.nixlore.dev>
In-Reply-To: <368080@nixpkgs.nixlore.dev>
References: <368080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368080/commits/be7d82397e5347a63dc85aca27cad70dbb21e37f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4cfa72545293229b28f24a687a8779477e3a1cb2)
---
 pkgs/by-name/ag/agebox/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ag/agebox/package.nix b/pkgs/by-name/ag/agebox/package.nix
index bad13fc543da..62219e46e576 100644
--- a/pkgs/by-name/ag/agebox/package.nix
+++ b/pkgs/by-name/ag/agebox/package.nix
@@ -1,12 +1,10 @@
 {
   lib,
-  # Required based on 'go' directive in go.mod,
-  # remove when Go in nixpkgs defaults to 1.23 or later.
-  buildGo123Module,
+  buildGoModule,
   fetchFromGitHub,
 }:
 
-buildGo123Module rec {
+buildGoModule rec {
   pname = "agebox";
   version = "0.7.2";
 
