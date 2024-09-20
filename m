From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-serve: make sure that we use the same perl for bindings and nix-serve
Date: Fri, 20 Sep 2024 18:07:23 +0000
Message-ID: <343319.patch.a60a05d438eb@nixpkgs.nixlore.dev>
In-Reply-To: <343319@nixpkgs.nixlore.dev>
References: <343319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343319/commits/a60a05d438ebbfb5eb4db81c14bb6fd2dd9df570
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-serve/default.nix | 2 +-
 pkgs/tools/package-management/nix/nix-perl.nix      | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix-serve/default.nix b/pkgs/tools/package-management/nix-serve/default.nix
index acff56e8c015..f8e181e9fa21 100644
--- a/pkgs/tools/package-management/nix-serve/default.nix
+++ b/pkgs/tools/package-management/nix-serve/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , bzip2
 , nixVersions
-, perl
 , makeWrapper
 , nixosTests
 , fetchpatch
@@ -13,6 +12,7 @@ let
   rev = "77ffa33d83d2c7c6551c5e420e938e92d72fec24";
   sha256 = "sha256-MJRdVO2pt7wjOu5Hk0eVeNbk5bK5+Uo/Gh9XfO4OlMY=";
   nix = nixVersions.nix_2_24;
+  inherit (nix.perl-bindings) perl;
 in
 
 stdenv.mkDerivation {
diff --git a/pkgs/tools/package-management/nix/nix-perl.nix b/pkgs/tools/package-management/nix/nix-perl.nix
index f80ce5698a2e..4c93fcef564a 100644
--- a/pkgs/tools/package-management/nix/nix-perl.nix
+++ b/pkgs/tools/package-management/nix/nix-perl.nix
@@ -87,4 +87,6 @@ in stdenv.mkDerivation (finalAttrs: {
   ];
 
   preConfigure = "export NIX_STATE_DIR=$TMPDIR";
+
+  passthru = { inherit perl; };
 })
