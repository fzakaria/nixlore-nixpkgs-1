From: "Lucy von Overheidt" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] networkmanager 1.50.2 -> 1.52.0
Date: Sat, 01 Mar 2025 09:52:41 +0000
Message-ID: <386036.patch.978c4b860cdc@nixpkgs.nixlore.dev>
In-Reply-To: <386036@nixpkgs.nixlore.dev>
References: <386036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386036/commits/978c4b860cdceecb011594b31dc6807a9feabf8b
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/networkmanager/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
index a560ec73a9a9..86ec728afdef 100644
--- a/pkgs/tools/networking/networkmanager/default.nix
+++ b/pkgs/tools/networking/networkmanager/default.nix
@@ -60,11 +60,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "networkmanager";
-  version = "1.50.2";
+  version = "1.52.0";
 
   src = fetchurl {
     url = "https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/releases/${finalAttrs.version}/downloads/NetworkManager-${finalAttrs.version}.tar.xz";
-    hash = "sha256-EEc76dOrifiiemi3v1vJVXhRpRg7dLYkHl4PpcaSH+8=";
+    hash = "sha256-NW8hoV2lHkIY/U0P14zqYeBnsRFqJc3e5K+d8FBi6S0=";
   };
 
   outputs = [ "out" "dev" "devdoc" "man" "doc" ];
@@ -106,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # DHCP clients
     "-Ddhcpcd=${dhcpcd}/bin/dhcpcd"
-    "-Ddhcpcanon=no"
+    #"-Ddhcpcanon=no" option does not exists anymore?
 
     # Miscellaneous
     # almost cross-compiles, however fails with
