From: "Timon Schelling" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kdenlive: add missing gtk3 gsettings-schemas
Date: Sat, 05 Jul 2025 22:48:03 +0000
Message-ID: <422809.patch.5b3ad4141937@nixpkgs.nixlore.dev>
In-Reply-To: <422809@nixpkgs.nixlore.dev>
References: <422809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422809/commits/5b3ad41419376f9b3a409600e85bff8a33d5e34e
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kdenlive depends on gtk3 gsettings-schemas, and their absence causes crashes, such as when saving a new project.
This resolves the issue by adding the required gsettings-schemas to XDG_DATA_DIRS via qtWrapperArgs.
---
 pkgs/kde/gear/kdenlive/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index eaddc66b65f2..1ba415abf651 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -14,6 +14,7 @@
   libv4l,
   open-timeline-io,
   frei0r,
+  gtk3,
 }:
 mkKdeDerivation {
   pname = "kdenlive";
@@ -49,6 +50,7 @@ mkKdeDerivation {
 
   qtWrapperArgs = [
     "--set FREI0R_PATH ${frei0r}/lib/frei0r-1"
+    "--suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}"
   ];
 
   meta.mainProgram = "kdenlive";
