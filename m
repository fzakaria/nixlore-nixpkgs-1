From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schroeder@limbus-medtec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] corretto: use majorVersion ("featureVersion") in pname
Date: Sat, 22 Mar 2025 17:32:31 +0000
Message-ID: <392159.patch.c666c5613a0e@nixpkgs.nixlore.dev>
In-Reply-To: <392159@nixpkgs.nixlore.dev>
References: <392159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392159/commits/c666c5613a0ec78bb413029ecd63a4593f02536d
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/corretto/mk-corretto.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index ae77a19385e9..baca120db3f9 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -18,12 +18,13 @@
 # builds. However, Corretto uses `gradle` as build tool (which in turn will
 # invoke `make`). The configure/build phases are adapted as needed.
 
-let
-  pname = "corretto";
-in
 # The version scheme is different between OpenJDK & Corretto.
 # See https://github.com/corretto/corretto-17/blob/release-17.0.8.8.1/build.gradle#L40
 # "major.minor.security.build.revision"
+let
+  majorVersion = builtins.head (lib.strings.splitString "." version); # same as "featureVersion" for OpenJDK
+  pname = "corretto${majorVersion}";
+in
 jdk.overrideAttrs (
   finalAttrs: oldAttrs: {
     inherit pname version src;
