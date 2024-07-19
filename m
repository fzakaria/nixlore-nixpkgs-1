From: "Leonardo Romor" <leonardo.romor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bant: 0.1.5 -> 0.1.6
Date: Fri, 19 Jul 2024 16:21:18 +0000
Message-ID: <328474.patch.aa932ca39e65@nixpkgs.nixlore.dev>
In-Reply-To: <328474@nixpkgs.nixlore.dev>
References: <328474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328474/commits/aa932ca39e652adbf2c4718ea770104854a22fa0
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bant/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
index 669e4ae1719b..d7bd9feb5b64 100644
--- a/pkgs/by-name/ba/bant/package.nix
+++ b/pkgs/by-name/ba/bant/package.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   bazel_6,
   jdk,
-  git,
 }:
 
 let
@@ -18,13 +17,13 @@ let
   };
 in buildBazelPackage rec {
   pname = "bant";
-  version = "0.1.5";
+  version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "hzeller";
     repo = "bant";
     rev = "v${version}";
-    hash = "sha256-3xGAznR/IHQHY1ISqmU8NxI90Pl57cdYeRDeLVh9L08=";
+    hash = "sha256-4h76ok2aN7WfD8OHIS0O2Dk924+hFXJXewKRM7XYjKw=";
   };
 
   bazelFlags = ["--registry" "file://${registry}"];
@@ -35,14 +34,13 @@ in buildBazelPackage rec {
 
   fetchAttrs = {
     sha256 = {
-      aarch64-linux = "sha256-jtItWNfl+ebQqU8VWmvLsgNYNARGxN8+CTBz2nZcBEY=";
-      x86_64-linux = "sha256-ACJqybpHoMSg2ApGWkIyhdAQjIhb8gxUdo8SuWJvTNE=";
+      aarch64-linux = "sha256-38O9HPKMjqpNCO+kC8hUlsJAclONVCj3oj/iVRwOEDo=";
+      x86_64-linux = "sha256-OUVjgVIBNh0j10dgk/l42bqmsGuBC56uf4Ei/IRXxBI=";
     }.${system} or (throw "No hash for system: ${system}");
   };
 
   nativeBuildInputs = [
     jdk
-    git
   ];
   bazel = bazel_6;
 
