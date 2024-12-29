From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos-option: link to nixos test
Date: Sun, 29 Dec 2024 15:15:05 +0000
Message-ID: <369151.patch.f2d7d55c1164@nixpkgs.nixlore.dev>
In-Reply-To: <369151@nixpkgs.nixlore.dev>
References: <369151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369151/commits/f2d7d55c1164601083034777074bb8410d2ac6a5
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-option/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-option/package.nix b/pkgs/by-name/ni/nixos-option/package.nix
index 1c84ce36b53e..10f1f51833ac 100644
--- a/pkgs/by-name/ni/nixos-option/package.nix
+++ b/pkgs/by-name/ni/nixos-option/package.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   man-db,
   nix,
+  nixosTests,
   shellcheck,
   stdenvNoCC,
 }:
@@ -62,6 +63,8 @@ stdenvNoCC.mkDerivation {
       }
   '';
 
+  passthru.tests.installer-simpleUefiSystemdBoot = nixosTests.installer.simpleUefiSystemdBoot;
+
   meta = {
     description = "Evaluate NixOS configuration and return the properties of given option";
     license = lib.licenses.mit;
