From: "Martin Schwaighofer" <3856390+mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kdenlive: add rnnoise-plugin
Date: Tue, 29 Apr 2025 12:49:32 +0000
Message-ID: <402815.patch.a88a7e4b7c5f@nixpkgs.nixlore.dev>
In-Reply-To: <402815@nixpkgs.nixlore.dev>
References: <402815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402815/commits/a88a7e4b7c5f9f9e83d13a55e515d76a9495c9a3
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kdenlive/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index eaddc66b65f2..5983b1bcbe63 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -1,6 +1,7 @@
 {
   mkKdeDerivation,
   replaceVars,
+  lib,
   mediainfo,
   mlt,
   glaxnimate,
@@ -14,6 +15,8 @@
   libv4l,
   open-timeline-io,
   frei0r,
+  rnnoise-plugin,
+  enablePlugins ? true,
 }:
 mkKdeDerivation {
   pname = "kdenlive";
@@ -47,8 +50,9 @@ mkKdeDerivation {
     open-timeline-io
   ];
 
-  qtWrapperArgs = [
+  qtWrapperArgs = lib.optionals enablePlugins [
     "--set FREI0R_PATH ${frei0r}/lib/frei0r-1"
+    "--prefix LADSPA_PATH : ${rnnoise-plugin}/lib/ladspa"
   ];
 
   meta.mainProgram = "kdenlive";
