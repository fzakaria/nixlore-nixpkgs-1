From: "wyndon" <wyndon@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lokinet: fix build (gcc13->gcc12)
Date: Mon, 15 Jan 2024 05:12:19 +0000
Message-ID: <281069.patch.f393a03e9b2b@nixpkgs.nixlore.dev>
In-Reply-To: <281069@nixpkgs.nixlore.dev>
References: <281069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281069/commits/f393a03e9b2b7b957f94c8f3d80a694fdd23ad78
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/lokinet.nix        | 1 -
 pkgs/applications/networking/p2p/lokinet/default.nix | 2 +-
 pkgs/top-level/all-packages.nix                      | 2 +-
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
index 8f64d3f0119f..765e2f058af0 100644
--- a/nixos/modules/services/networking/lokinet.nix
+++ b/nixos/modules/services/networking/lokinet.nix
@@ -110,7 +110,6 @@ in with lib; {
       wantedBy = [ "multi-user.target" ];
 
       preStart = ''
-        ln -sf ${cfg.package}/share/bootstrap.signed ${dataDir}
         ${pkgs.coreutils}/bin/install -m 600 ${configFile} ${dataDir}/lokinet.ini
 
         ${optionalString (cfg.settings.network.keyfile != null) ''
diff --git a/pkgs/applications/networking/p2p/lokinet/default.nix b/pkgs/applications/networking/p2p/lokinet/default.nix
index f77323d2bcf6..ae50aeecea28 100644
--- a/pkgs/applications/networking/p2p/lokinet/default.nix
+++ b/pkgs/applications/networking/p2p/lokinet/default.nix
@@ -52,7 +52,7 @@ in stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DGIT_VERSION=v${version}"
-    "-DWITH_BOOTSTRAP=OFF" # we provide bootstrap files manually
+    "-DWITH_BOOTSTRAP=OFF" # already bundled in the executable
     "-DWITH_SETCAP=OFF"
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86c8ebe6ef14..89bf925b60d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33387,7 +33387,7 @@ with pkgs;
     portaudio = null;
   };
 
-  lokinet = callPackage ../applications/networking/p2p/lokinet { };
+  lokinet = pin-to-gcc12-if-gcc13 (callPackage ../applications/networking/p2p/lokinet { });
 
   losslesscut-bin = callPackage ../applications/video/losslesscut-bin { };
 
