From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/67] Avoid top-level `with ...;` in pkgs/development/skaware-packages/mdevd/default.nix
Date: Tue, 19 Mar 2024 23:07:44 +0000
Message-ID: <297289.patch.03cc519ba9fd@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/03cc519ba9fdc5dd08888580df68e735d3f16aaa
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/skaware-packages/mdevd/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/skaware-packages/mdevd/default.nix b/pkgs/development/skaware-packages/mdevd/default.nix
index 9f4caa4ed025..fcac270a8607 100644
--- a/pkgs/development/skaware-packages/mdevd/default.nix
+++ b/pkgs/development/skaware-packages/mdevd/default.nix
@@ -1,6 +1,9 @@
 { lib, skawarePackages }:
 
-with skawarePackages;
+let
+  inherit (lib) platforms;
+  inherit (skawarePackages) buildPackage mdevd skalibs;
+in
 
 buildPackage {
   pname = "mdevd";
@@ -8,7 +11,7 @@ buildPackage {
   sha256 = "9uzw73zUjQTvx1rLLa2WfYULyIFb2wCY8cnvBDOU1DA=";
 
   description = "mdev-compatible Linux hotplug manager daemon";
-  platforms = lib.platforms.linux;
+  platforms = platforms.linux;
 
   outputs = [ "bin" "out" "dev" "doc" ];
 
