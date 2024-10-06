From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] chrony: 4.5 -> 4.5.1
Date: Sun, 06 Oct 2024 11:11:51 +0000
Message-ID: <346858.patch.a92e2bdc3dc2@nixpkgs.nixlore.dev>
In-Reply-To: <346858@nixpkgs.nixlore.dev>
References: <346858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346858/commits/a92e2bdc3dc20a09a766db85e4c71cff95f5e50b
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chrony/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ch/chrony/package.nix b/pkgs/by-name/ch/chrony/package.nix
index c4af70ae6298..9cfdfd020c2e 100644
--- a/pkgs/by-name/ch/chrony/package.nix
+++ b/pkgs/by-name/ch/chrony/package.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv'.mkDerivation rec {
   pname = "chrony";
-  version = "4.5";
+  version = "4.6.1";
 
   src = fetchurl {
-    url = "https://download.tuxfamily.org/chrony/${pname}-${version}.tar.gz";
-    hash = "sha256-Gf4dn0Zk1EWmmpbHHo/bYLzY3yTHPROG4CKH9zZq1CI=";
+    url = "https://chrony-project.org/releases/${pname}-${version}.tar.gz";
+    hash = "sha256-Vx/3P78K4wl/BgTsouALHYuy6Rr/4aNJR4X/IdYZnFw=";
   };
 
   outputs = [
@@ -66,6 +66,7 @@ stdenv'.mkDerivation rec {
     patchShebangs test
 
     # nts_ke_session unit test fails, so drop it.
+    # TODO: try again when updating?
     rm test/unit/nts_ke_session.c
   '';
 
@@ -80,7 +81,7 @@ stdenv'.mkDerivation rec {
 
   meta = {
     description = "Sets your computer's clock from time servers on the Net";
-    homepage = "https://chrony.tuxfamily.org/";
+    homepage = "https://chrony-project.org/";
     license = lib.licenses.gpl2Only;
     platforms =
       with lib.platforms;
