From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcdf-cxx4,netcdfcxx4: use netcdf-cxx4 instead of netcdfcxx4
Date: Tue, 31 Oct 2023 02:57:52 +0000
Message-ID: <264505.patch.eb314e20becd@nixpkgs.nixlore.dev>
In-Reply-To: <264505@nixpkgs.nixlore.dev>
References: <264505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264505/commits/eb314e20becd6d639d6124d18577f12dd952a393
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nco/default.nix | 4 ++--
 pkgs/top-level/aliases.nix                 | 1 +
 pkgs/top-level/all-packages.nix            | 4 +++-
 3 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/nco/default.nix b/pkgs/development/libraries/nco/default.nix
index ef4e423d059a..a29e67dcd0f8 100644
--- a/pkgs/development/libraries/nco/default.nix
+++ b/pkgs/development/libraries/nco/default.nix
@@ -7,7 +7,7 @@
 , lib
 , libtool
 , netcdf
-, netcdfcxx4
+, netcdf-cxx4
 , stdenv
 , udunits
 , which
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     gsl
     netcdf
-    netcdfcxx4
+    netcdf-cxx4
     udunits
   ];
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 85ac74fae7db..049653a9f33c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -597,6 +597,7 @@ mapAliases ({
 
   net_snmp = throw "'net_snmp' has been renamed to/replaced by 'net-snmp'"; # Converted to throw 2023-09-10
   netbox_3_3 = throw "netbox 3.3 series has been removed as it was EOL"; # Added 2023-09-02
+  netcdfcxx4 = netcdf-cxx4; # Added 2023-10-31
   nagiosPluginsOfficial = monitoring-plugins;
   neochat = libsForQt5.kdeGear.neochat; # added 2022-05-10
   nitrokey-udev-rules = libnitrokey; # Added 2023-03-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a79e27a20611..5c25b0822631 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11094,7 +11094,9 @@ with pkgs;
     hdf5 = hdf5-mpi.override { usev110Api = true; };
   };
 
-  netcdfcxx4 = callPackage ../development/libraries/netcdf-cxx4 { };
+  netcdf-cxx4 = callPackage ../development/libraries/netcdf-cxx4 {
+    hdf5 = hdf5_1_10;
+  };
 
   netcdffortran = callPackage ../development/libraries/netcdf-fortran {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation;
