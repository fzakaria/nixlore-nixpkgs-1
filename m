From: "Gaurang Ingale" <61673439+gaurang-ingale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make the Logseq package accept command line arguments
Date: Sun, 28 Jan 2024 17:15:15 +0000
Message-ID: <284578.patch.e1ec1ec2b756@nixpkgs.nixlore.dev>
In-Reply-To: <284578@nixpkgs.nixlore.dev>
References: <284578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284578/commits/e1ec1ec2b756b84dbf0a833c05705ac39a7bd468
X-GitHub-Login: gaurang-ingale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow adding command line arguments to the Logseq package using Nix Overlays.


A good example of this is the Edge Browser package.

https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
---
 pkgs/applications/misc/logseq/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
index 837efc04491b..a71eae9677d6 100644
--- a/pkgs/applications/misc/logseq/default.nix
+++ b/pkgs/applications/misc/logseq/default.nix
@@ -7,6 +7,8 @@
 , electron_27
 , git
 , nix-update-script
+# allow a way to add permanent command line arguments to this package using overlays. e.g "--enable-features=UseOzonePlatform"
+, commandLineArgs ? ""
 }:
 
 stdenv.mkDerivation (finalAttrs: let
@@ -61,6 +63,7 @@ in {
       --set "LOCAL_GIT_DIRECTORY" ${git} \
       --add-flags $out/share/${pname}/resources/app \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+      --add-flags ${lib.escapeShellArg commandLineArgs} \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}"
   '';
 
