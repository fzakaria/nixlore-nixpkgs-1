From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] tipp10: support running under wayland
Date: Sun, 01 Dec 2024 18:35:19 +0000
Message-ID: <360831.patch.b470ee270726@nixpkgs.nixlore.dev>
In-Reply-To: <360831@nixpkgs.nixlore.dev>
References: <360831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360831/commits/b470ee270726ba8ab0ee7a089acf2f859ff30558
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In qt6, the wayland support is provided by the application rather than the system environment

Change-Id: I401e6baf2ddac4cd7535dd1cf40407aa15aeed4e
---
 pkgs/applications/misc/tipp10/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/tipp10/default.nix b/pkgs/applications/misc/tipp10/default.nix
index 09a38a501e5e..2986d7981b35 100644
--- a/pkgs/applications/misc/tipp10/default.nix
+++ b/pkgs/applications/misc/tipp10/default.nix
@@ -1,5 +1,5 @@
 { stdenv, cmake, lib, fetchFromGitLab,
-  qtmultimedia, qttools, wrapQtAppsHook, ... }:
+  qtmultimedia, qttools, qtwayland, wrapQtAppsHook, ... }:
 
 stdenv.mkDerivation rec {
   pname = "tipp10";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake qttools wrapQtAppsHook ];
-  buildInputs = [ qtmultimedia ];
+  buildInputs = [ qtmultimedia qtwayland ];
 
   meta = {
     description = "Learn and train typing with the ten-finger system";
