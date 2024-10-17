From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] perl538: remove, perl540: rename to perl5
Date: Thu, 17 Oct 2024 14:07:47 +0000
Message-ID: <349288.patch.422af29238f8@nixpkgs.nixlore.dev>
In-Reply-To: <349288@nixpkgs.nixlore.dev>
References: <349288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349288/commits/422af29238f801a33bbc6130b6432bbf07235451
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/default.nix     | 12 ++----------
 pkgs/development/interpreters/perl/interpreter.nix |  2 +-
 pkgs/top-level/all-packages.nix                    |  9 ++++-----
 3 files changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
index 8fd99172be10..9159f2fc90d6 100644
--- a/pkgs/development/interpreters/perl/default.nix
+++ b/pkgs/development/interpreters/perl/default.nix
@@ -55,16 +55,8 @@ let
 
 in rec {
   # Maint version
-  perl538 = callPackage ./interpreter.nix {
-    self = perl538;
-    version = "5.38.2";
-    sha256 = "sha256-oKMVNEUet7g8fWWUpJdUOlTUiLyQygD140diV39AZV4=";
-    inherit passthruFun;
-  };
-
-  # Maint version
-  perl540 = callPackage ./interpreter.nix {
-    self = perl540;
+  perl5 = callPackage ./interpreter.nix {
+    self = perl5;
     version = "5.40.0";
     sha256 = "sha256-x0A0jzVzljJ6l5XT6DI7r9D+ilx4NfwcuroMyN/nFh8=";
     inherit passthruFun;
diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index d23eb7355d6a..66101aae747b 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -14,7 +14,7 @@
 , zlib
 , config
 , passthruFun
-, perlAttr ? "perl${lib.versions.major version}${lib.versions.minor version}"
+, perlAttr ? "perl${lib.versions.major version}"
 , enableThreading ? true, coreutils, makeWrapper
 , enableCrypt ? true, libxcrypt ? null
 , overrides ? config.perlPackageOverrides or (p: {}) # TODO: (self: super: {}) like in python
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cec1f474386..815592278b12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24006,13 +24006,12 @@ with pkgs;
   ### DEVELOPMENT / PERL MODULES
 
   perlInterpreters = import ../development/interpreters/perl { inherit callPackage; };
-  inherit (perlInterpreters) perl538 perl540;
+  inherit (perlInterpreters) perl5;
 
-  perl538Packages = recurseIntoAttrs perl538.pkgs;
-  perl540Packages = recurseIntoAttrs perl540.pkgs;
+  perl5Packages = recurseIntoAttrs perl5.pkgs;
 
-  perl = perl540;
-  perlPackages = perl540Packages;
+  perl = perl5;
+  perlPackages = perl5Packages;
 
   ack = perlPackages.ack;
 
