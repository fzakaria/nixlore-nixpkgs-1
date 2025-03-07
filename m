From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] apcupsd: replace util-linux with unixtools.col
Date: Fri, 07 Mar 2025 21:23:33 +0000
Message-ID: <388046.patch.bfe897e7b449@nixpkgs.nixlore.dev>
In-Reply-To: <388046@nixpkgs.nixlore.dev>
References: <388046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388046/commits/bfe897e7b449de9b61f5d73ab11fd6ba45443396
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apcupsd build process does not need the whole util-linux package, col is
sufficient.

Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/ap/apcupsd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apcupsd/package.nix b/pkgs/by-name/ap/apcupsd/package.nix
index 5d6e8ee1b8c6..1b1920cddce8 100644
--- a/pkgs/by-name/ap/apcupsd/package.nix
+++ b/pkgs/by-name/ap/apcupsd/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   systemd,
-  util-linux,
+  unixtools,
   coreutils,
   wall,
   hostname,
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     man
-    util-linux
+    unixtools.col
   ];
   buildInputs = lib.optional enableCgiScripts gd;
 
