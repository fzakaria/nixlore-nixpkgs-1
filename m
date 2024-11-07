From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ox: add updateScript
Date: Thu, 07 Nov 2024 18:01:27 +0000
Message-ID: <354285.patch.5e9fc8745829@nixpkgs.nixlore.dev>
In-Reply-To: <354285@nixpkgs.nixlore.dev>
References: <354285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354285/commits/5e9fc87458299705c0672985da0f707b8239a8cd
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/ox/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ox/ox/package.nix b/pkgs/by-name/ox/ox/package.nix
index 5890b1af9cd4..c09d94b7c35c 100644
--- a/pkgs/by-name/ox/ox/package.nix
+++ b/pkgs/by-name/ox/ox/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform, testers, ox }:
+{ lib, stdenv, fetchFromGitHub, rustPlatform, testers, nix-update-script, ox }:
 
 rustPlatform.buildRustPackage rec {
   pname = "ox";
@@ -17,6 +17,8 @@ rustPlatform.buildRustPackage rec {
     tests.version = testers.testVersion {
       package = ox;
     };
+
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
