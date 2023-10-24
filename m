From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.net: unstable-2023-09-27 -> unstable-2023-10-24
Date: Tue, 24 Oct 2023 14:30:28 +0000
Message-ID: <263152.patch.f1969f72ac04@nixpkgs.nixlore.dev>
In-Reply-To: <263152@nixpkgs.nixlore.dev>
References: <263152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263152/commits/f1969f72ac0419f07744f2b7ad1b1af2bdc3500e
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/net.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/shells/nushell/plugins/net.nix b/pkgs/shells/nushell/plugins/net.nix
index 940b2d0aff02..df806740b6d5 100644
--- a/pkgs/shells/nushell/plugins/net.nix
+++ b/pkgs/shells/nushell/plugins/net.nix
@@ -4,18 +4,18 @@
 , stdenv
 , IOKit
 , CoreFoundation
-, nix-update-script
+, unstableGitUpdater
 }:
 
 rustPlatform.buildRustPackage {
   pname = "nu-plugin-net";
-  version = "unstable-2023-09-27";
+  version = "unstable-2023-10-24";
 
   src = fetchFromGitHub {
     owner = "fennewald";
     repo = "nu_plugin_net";
-    rev = "1761ed3d7f68925f1234316bd62c91d1d9d7cb4d";
-    hash = "sha256-ZEktfN/zg/VIiBGq/o0T05tLViML2TzfuLw0qliPQg8=";
+    rev = "8b63996ea2ff8bf282c9b0f5f6d01960cfe3d074";
+    hash = "sha256-QFo2cMI41GDBsuPNay5MyVyY+HdrLjAWedz8kDNA3JY=";
   };
 
   cargoHash = "sha256-bRw9V75VnOL1n2jPs6QI/A3pik00pGiA9ZzQk1F1JRI=";
@@ -29,9 +29,7 @@ rustPlatform.buildRustPackage {
     IOKit
   ];
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = unstableGitUpdater { };
 
   meta = with lib; {
     description = "A nushell plugin to list system network interfaces";
