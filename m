From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arm-trusted-firmware: switch to finalAttrs style
Date: Tue, 08 Jul 2025 14:05:50 +0000
Message-ID: <423492.patch.a82a466fbe2d@nixpkgs.nixlore.dev>
In-Reply-To: <423492@nixpkgs.nixlore.dev>
References: <423492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423492/commits/a82a466fbe2d3a43528e438c9a31aa7d79dde9f0
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/arm-trusted-firmware/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index 743e429c0051..cde513fafca2 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -36,7 +36,8 @@ let
     in
 
     stdenv.mkDerivation (
-      rec {
+      finalAttrs:
+      {
 
         pname = "arm-trusted-firmware${lib.optionalString (platform != null) "-${platform}"}";
         version = "2.12.1";
@@ -44,7 +45,7 @@ let
         src = fetchFromGitHub {
           owner = "ARM-software";
           repo = "arm-trusted-firmware";
-          tag = "lts-v${version}";
+          tag = "lts-v${finalAttrs.version}";
           hash = "sha256-yPWygW1swSwL3DrHPNIlTeTeV7XG4C9ALFA/+OTiz+4=";
         };
 
