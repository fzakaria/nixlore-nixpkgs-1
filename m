From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ferdi: drop
Date: Thu, 22 Aug 2024 20:04:22 +0000
Message-ID: <336612.patch.00b14ffd84d4@nixpkgs.nixlore.dev>
In-Reply-To: <336612@nixpkgs.nixlore.dev>
References: <336612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336612/commits/00b14ffd84d4a4e674c8a149471ae4ff95e40173
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package was marked as insecure 2 years ago in ae36fbe7f946b2cef58c5b26ef602242c80ee654.
Upstream homepage appears to be dead now so it is very unlikely this will be resolved.
---
 .../instant-messengers/ferdi/default.nix      | 38 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/ferdi/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/ferdi/default.nix b/pkgs/applications/networking/instant-messengers/ferdi/default.nix
deleted file mode 100644
index f3362ab77501..000000000000
--- a/pkgs/applications/networking/instant-messengers/ferdi/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, mkFranzDerivation, fetchurl, xorg, xdg-utils, buildEnv, writeShellScriptBin }:
-
-let
-  mkFranzDerivation' = mkFranzDerivation.override {
-    xdg-utils = buildEnv {
-      name = "xdg-utils-for-ferdi";
-      paths = [
-        xdg-utils
-        (lib.hiPrio (writeShellScriptBin "xdg-open" ''
-          unset GDK_BACKEND
-          exec ${xdg-utils}/bin/xdg-open "$@"
-        ''))
-      ];
-    };
-  };
-in
-mkFranzDerivation' rec {
-  pname = "ferdi";
-  name = "Ferdi";
-  version = "5.8.1";
-  src = fetchurl {
-    url = "https://master.dl.sourceforge.net/project/ferdi.mirror/v${version}/ferdi_${version}_amd64.deb";
-    sha256 = "sha256-Bl7bM5iDQlfPSZxksqlg7GbuwWlm53QkOf/TQEg3/n0=";
-  };
-  extraBuildInputs = [ xorg.libxshmfence ];
-  meta = with lib; {
-    description = "Combine your favorite messaging services into one application";
-    homepage = "https://getferdi.com/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = licenses.asl20;
-    maintainers = with maintainers; [ davidtwco ];
-    platforms = [ "x86_64-linux" ];
-    hydraPlatforms = [ ];
-    knownVulnerabilities = [
-      "CVE-2022-32320"
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 174e39be5701..1887c1698393 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -445,6 +445,7 @@ mapAliases ({
   fastnlo_toolkit = fastnlo-toolkit; # Added 2024-01-03
   fcitx5-catppuccin = catppuccin-fcitx5; # Added 2024-06-19
   inherit (luaPackages) fennel; # Added 2022-09-24
+  ferdi = throw "'ferdi' has been removed, upstream does not exist anymore and the package is insecure"; # Added 2024-08-22
   fetchFromGithub = throw "You meant fetchFromGitHub, with a capital H"; # preserve
   ffmpeg_5 = throw "ffmpeg_5 has been removed, please use a newer version or ffmpeg_4 for compatibility"; # Added 2024-07-12
   ffmpeg_5-headless = throw "ffmpeg_5-headless has been removed, please use a newer version or ffmpeg_4-headless for compatibility"; # Added 2024-07-12
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80a71f731b9d..f8ef89f9e974 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7896,10 +7896,6 @@ with pkgs;
 
   fprintd-tod = callPackage ../tools/security/fprintd/tod.nix { };
 
-  ferdi = callPackage ../applications/networking/instant-messengers/ferdi {
-    mkFranzDerivation = callPackage ../applications/networking/instant-messengers/franz/generic.nix { };
-  };
-
   ferdium = callPackage ../applications/networking/instant-messengers/ferdium {
     mkFranzDerivation = callPackage ../applications/networking/instant-messengers/franz/generic.nix { };
   };
