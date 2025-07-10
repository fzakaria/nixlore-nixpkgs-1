From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_framac:_30.0_(Zinc)_=E2=86=92_31.0_(Gallium)?=
Date: Thu, 10 Jul 2025 19:51:39 +0000
Message-ID: <424137.patch.11825643a37a@nixpkgs.nixlore.dev>
In-Reply-To: <424137@nixpkgs.nixlore.dev>
References: <424137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424137/commits/11825643a37a18ffe698ecc9e581b9304f349a80
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framac/package.nix | 6 +++---
 pkgs/top-level/all-packages.nix    | 9 ---------
 2 files changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/fr/framac/package.nix b/pkgs/by-name/fr/framac/package.nix
index d600835c11e4..e26047b7aaf4 100644
--- a/pkgs/by-name/fr/framac/package.nix
+++ b/pkgs/by-name/fr/framac/package.nix
@@ -46,12 +46,12 @@ in
 
 stdenv.mkDerivation rec {
   pname = "frama-c";
-  version = "30.0";
-  slang = "Zinc";
+  version = "31.0";
+  slang = "Gallium";
 
   src = fetchurl {
     url = "https://frama-c.com/download/frama-c-${version}-${slang}.tar.gz";
-    hash = "sha256-OsD5lSYeyCmnvQQr9w/CmsY3kCnrnfMLzARHSOtNKlY=";
+    hash = "sha256-qUOE8A1TeRy7S02Dq0Fge8cZYtQkYfAtcRFsT/bcpWc=";
   };
 
   preConfigure = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1106bcc38e36..80f867cad69e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7234,15 +7234,6 @@ with pkgs;
 
   flow = callPackage ../development/tools/analysis/flow { };
 
-  framac = callPackage ../by-name/fr/framac/package.nix {
-    ocamlPackages = ocaml-ng.ocamlPackages_5_2;
-    why3 = why3.override {
-      version = "1.7.2";
-      coqPackages = coqPackages_8_18;
-      ocamlPackages = ocaml-ng.ocamlPackages_5_2;
-    };
-  };
-
   fswatch = callPackage ../development/tools/misc/fswatch {
     autoreconfHook = buildPackages.autoreconfHook269;
   };
