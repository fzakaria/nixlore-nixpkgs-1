From: "lain ping tool" <35755164+l1npengtul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Apply suggestions from code review
Date: Tue, 07 Jan 2025 11:34:27 +0000
Message-ID: <371759.patch.6685e47cbb79@nixpkgs.nixlore.dev>
In-Reply-To: <371759@nixpkgs.nixlore.dev>
References: <371759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371759/commits/6685e47cbb7991ab71f867432f21c3865e1868b5
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nicoo <nicoo@mur.at>
---
 pkgs/by-name/ai/airwin2rack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index 8c2ab1085e70..192ed39ac8a6 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -41,7 +41,7 @@ let
     fetchSubmodules = true;
   };
 
-  vcvRackSdk = if enableVCVRack then (srcOnly pkgs.vcv-rack) else null;
+  vcvRackSdk = srcOnly pkgs.vcv-rack;
   pname = "airwin2rack";
   version = "2.13.0";
 in
@@ -150,7 +150,7 @@ stdenv.mkDerivation {
     ln -s ${clapJuceExtensions} src-juce/clap-juce-extensions
   '';
 
-  preConfigure = (lib.optionalString enableVCVRack ''export RACK_DIR=${vcvRackSdk}'');
+  preConfigure = lib.optionalString enableVCVRack ''export RACK_DIR=${vcvRackSdk}'';
 
   buildPhase = ''
     cmake --build . --target awcons-products ${lib.optionalString enableVCVRack "build_plugin"} --parallel $NIX_BUILD_CORES
