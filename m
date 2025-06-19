From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sumatools: drop
Date: Thu, 19 Jun 2025 18:47:49 +0000
Message-ID: <418232.patch.63827485d6ac@nixpkgs.nixlore.dev>
In-Reply-To: <418232@nixpkgs.nixlore.dev>
References: <418232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418232/commits/63827485d6acf4e7463d144e179023fa0568cf00
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All derivations fail to build with GCC 14 and their repositories were
archived upstream [1]-[3].

[1] https://git.metabarcoding.org/obitools/sumaclust
[2] https://git.metabarcoding.org/obitools/sumalibs
[3] https://git.metabarcoding.org/obitools/sumatra

(cherry picked from commit 6f20f07dd704c4a83e8c236e51c04e2f1a05d6db)
---
 .../science/biology/sumatools/default.nix     | 77 -------------------
 pkgs/top-level/aliases.nix                    |  3 +
 pkgs/top-level/all-packages.nix               |  6 --
 3 files changed, 3 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/applications/science/biology/sumatools/default.nix

diff --git a/pkgs/applications/science/biology/sumatools/default.nix b/pkgs/applications/science/biology/sumatools/default.nix
deleted file mode 100644
index fc07cd661c56..000000000000
--- a/pkgs/applications/science/biology/sumatools/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  gccStdenv,
-  fetchFromGitLab,
-  zlib,
-}:
-
-let
-  stdenv = gccStdenv;
-  meta = with lib; {
-    description = "Fast and exact comparison and clustering of sequences";
-    homepage = "https://metabarcoding.org/sumatra";
-    maintainers = [ maintainers.bzizou ];
-    platforms = platforms.unix;
-  };
-
-in
-rec {
-
-  # Suma library
-  sumalibs = stdenv.mkDerivation rec {
-    version = "1.0.34";
-    pname = "sumalibs";
-    src = fetchFromGitLab {
-      domain = "git.metabarcoding.org";
-      owner = "obitools";
-      repo = pname;
-      rev = "sumalib_v${version}";
-      sha256 = "0hwkrxzfz7m5wdjvmrhkjg8kis378iaqr5n4nhdhkwwhn8x1jn5a";
-    };
-    makeFlags = [ "PREFIX=$(out)" ];
-    inherit meta;
-  };
-
-  # Sumatra
-  sumatra = stdenv.mkDerivation rec {
-    version = "1.0.34";
-    pname = "sumatra";
-    src = fetchFromGitLab {
-      domain = "git.metabarcoding.org";
-      owner = "obitools";
-      repo = pname;
-      rev = "${pname}_v${version}";
-      sha256 = "1bbpbdkshdc3xffqnr1qfy8qk64ldsmdc3s8mrcrlx132rgbi5f6";
-    };
-    buildInputs = [
-      sumalibs
-      zlib
-    ];
-    makeFlags = [
-      "LIBSUMA=${sumalibs}/lib/libsuma.a"
-      "LIBSUMAPATH=-L${sumalibs}"
-      "PREFIX=$(out)"
-    ];
-    inherit meta;
-  };
-
-  # Sumaclust
-  sumaclust = stdenv.mkDerivation rec {
-    version = "1.0.34";
-    pname = "sumaclust";
-    src = fetchFromGitLab {
-      domain = "git.metabarcoding.org";
-      owner = "obitools";
-      repo = pname;
-      rev = "${pname}_v${version}";
-      sha256 = "0x8yi3k3jxhmv2krp4rcjlj2f9zg0qrk7gx4kpclf9c3yxgsgrds";
-    };
-    buildInputs = [ sumalibs ];
-    makeFlags = [
-      "LIBSUMA=${sumalibs}/lib/libsuma.a"
-      "LIBSUMAPATH=-L${sumalibs}"
-      "PREFIX=$(out)"
-    ];
-    inherit meta;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 446c93001dee..f855c5ba5134 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1800,6 +1800,9 @@ mapAliases {
   strawberry-qt5 = throw "strawberry-qt5 has been replaced by strawberry-qt6"; # Added 2024-11-22
   strelka = throw "strelka depends on Python 2.6+, and does not support Python 3."; # Added 2025-03-17
   suidChroot = throw "'suidChroot' has been dropped as it was unmaintained, failed to build and had questionable security considerations"; # Added 2025-05-17
+  sumaclust = throw "'sumaclust' has been removed as it was archived upstream and broken with GCC 14"; # Added 2025-06-14
+  sumalibs = throw "'sumalibs' has been removed as it was archived upstream and broken with GCC 14"; # Added 2025-06-14
+  sumatra = throw "'sumatra' has been removed as it was archived upstream and broken with GCC 14"; # Added 2025-06-14
   sumneko-lua-language-server = lua-language-server; # Added 2023-02-07
   sumokoin = throw "sumokoin has been removed as it was abandoned upstream"; # Added 2024-11-23
   supertag = throw "supertag has been removed as it was abandoned upstream and fails to build"; # Added 2025-04-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0960b45da6a5..0439f3ba3a75 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15639,12 +15639,6 @@ with pkgs;
 
   samtools = callPackage ../applications/science/biology/samtools { };
 
-  inherit (callPackages ../applications/science/biology/sumatools { })
-    sumalibs
-    sumaclust
-    sumatra
-    ;
-
   trimmomatic = callPackage ../applications/science/biology/trimmomatic {
     jdk = pkgs.jdk21_headless;
     # Reduce closure size
