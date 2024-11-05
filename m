From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limesctl: drop
Date: Tue, 05 Nov 2024 10:17:03 +0000
Message-ID: <353788.patch.e9d417cdd14b@nixpkgs.nixlore.dev>
In-Reply-To: <353788@nixpkgs.nixlore.dev>
References: <353788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353788/commits/e9d417cdd14b2bf9dcd09d0a396d6489f898958b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/limesctl/default.nix | 25 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 1 insertion(+), 27 deletions(-)
 delete mode 100644 pkgs/applications/misc/limesctl/default.nix

diff --git a/pkgs/applications/misc/limesctl/default.nix b/pkgs/applications/misc/limesctl/default.nix
deleted file mode 100644
index 00323a259db2..000000000000
--- a/pkgs/applications/misc/limesctl/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "limesctl";
-  version = "3.3.2";
-
-  src = fetchFromGitHub {
-    owner = "sapcc";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-UYQe2C50tB1uc5ij8oh+RBaFg9UYWwPmJ77LCJ11Ml4=";
-  };
-
-  vendorHash = null;
-
-  subPackages = [ "." ];
-
-  meta = with lib; {
-    description = "CLI for Limes";
-    homepage = "https://github.com/sapcc/limesctl";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ SuperSandro2000 ];
-    mainProgram = "limesctl";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f655cc081273..41d724e11bb6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -637,6 +637,7 @@ mapAliases {
   libyamlcpp_0_3 = yaml-cpp_0_3; # Added 2023-01-29
   lightdm_gtk_greeter = lightdm-gtk-greeter; # Added 2022-08-01
   lightstep-tracer-cpp = throw "lightstep-tracer-cpp is deprecated since 2022-08-29; the upstream recommends migration to opentelemetry projects.";
+  limesctl = throw "limesctl has been removed because it is insignificant."; # Added 2024-11-05
   linux_wallpaperengine = throw "linux_wallpaperengine was removed due to freeimage dependency"; # Added 2024-07-19
   lispPackages_new = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   lispPackages = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93b3328646d7..04573f9624d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29392,8 +29392,6 @@ with pkgs;
     withPortAudio = stdenv.hostPlatform.isDarwin;
   };
 
-  limesctl = callPackage ../applications/misc/limesctl { };
-
   linssid = libsForQt5.callPackage ../applications/networking/linssid { };
 
   linvstmanager = qt5.callPackage ../applications/audio/linvstmanager { };
