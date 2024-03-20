From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] perlPackages.Tirex: add passthru.updateScript
Date: Wed, 20 Mar 2024 23:46:55 +0000
Message-ID: <297573.patch.eac643f33892@nixpkgs.nixlore.dev>
In-Reply-To: <297573@nixpkgs.nixlore.dev>
References: <297573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297573/commits/eac643f338927f08846a0757faa838c72cb7f7f2
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/perl-modules/Tirex/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/perl-modules/Tirex/default.nix b/pkgs/development/perl-modules/Tirex/default.nix
index 3fffc0927df5..c95f0a4c6355 100644
--- a/pkgs/development/perl-modules/Tirex/default.nix
+++ b/pkgs/development/perl-modules/Tirex/default.nix
@@ -7,6 +7,7 @@
 , JSON
 , LWP
 , mapnik
+, nix-update-script
 }:
 
 buildPerlPackage rec {
@@ -43,6 +44,8 @@ buildPerlPackage rec {
     rmdir $out/$out $out/nix/store $out/nix
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tools for running a map tile server";
     homepage = "https://wiki.openstreetmap.org/wiki/Tirex";
