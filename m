From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] userborn: add updateScript
Date: Wed, 04 Sep 2024 08:15:33 +0000
Message-ID: <339469.patch.d0b21a436360@nixpkgs.nixlore.dev>
In-Reply-To: <339469@nixpkgs.nixlore.dev>
References: <339469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339469/commits/d0b21a436360339b34bedcd02b77f0410ae2b811
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/userborn/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/us/userborn/package.nix b/pkgs/by-name/us/userborn/package.nix
index eee94b9f0ccf..c8047e7d1761 100644
--- a/pkgs/by-name/us/userborn/package.nix
+++ b/pkgs/by-name/us/userborn/package.nix
@@ -5,6 +5,7 @@
   makeBinaryWrapper,
   mkpasswd,
   nixosTests,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -35,6 +36,7 @@ rustPlatform.buildRustPackage rec {
   stripAllList = [ "bin" ];
 
   passthru = {
+    updateScript = nix-update-script { };
     tests = {
       inherit (nixosTests)
         userborn
