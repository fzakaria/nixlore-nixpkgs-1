From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gfn-electron: pin electron_35
Date: Fri, 04 Jul 2025 13:54:08 +0000
Message-ID: <422425.patch.4636764b98c0@nixpkgs.nixlore.dev>
In-Reply-To: <422425@nixpkgs.nixlore.dev>
References: <422425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422425/commits/4636764b98c007e66aac9236d79ada71150c8e93
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not build with newer releases of electron yet.
---
 pkgs/by-name/gf/gfn-electron/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gf/gfn-electron/package.nix b/pkgs/by-name/gf/gfn-electron/package.nix
index 576a87024575..ccddb1b12b05 100644
--- a/pkgs/by-name/gf/gfn-electron/package.nix
+++ b/pkgs/by-name/gf/gfn-electron/package.nix
@@ -2,12 +2,13 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  electron,
+  electron_35,
   nix-update-script,
   makeBinaryWrapper,
   python3,
 }:
 let
+  electron = electron_35;
   version = "2.2.0";
 in
 buildNpmPackage {
