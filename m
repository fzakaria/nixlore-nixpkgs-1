From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telepathy-mission-control: fix cross build
Date: Sat, 11 Jan 2025 15:03:20 +0000
Message-ID: <372953.patch.c604a63d30b1@nixpkgs.nixlore.dev>
In-Reply-To: <372953@nixpkgs.nixlore.dev>
References: <372953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372953/commits/c604a63d30b143a68d333abdc700b771a11260d1
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telepathy-mission-control/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/telepathy-mission-control/package.nix b/pkgs/by-name/te/telepathy-mission-control/package.nix
index c4ca90ec31e7..616b138ffde8 100644
--- a/pkgs/by-name/te/telepathy-mission-control/package.nix
+++ b/pkgs/by-name/te/telepathy-mission-control/package.nix
@@ -27,13 +27,13 @@ stdenv.mkDerivation rec {
     sha256 = "0ibs575pfr0wmhfcw6ln6iz7gw2y45l3bah11rksf6g9jlwsxy1d";
   };
 
-  buildInputs = [
-    python3
-  ]; # ToDo: optional stuff missing
+  # TODO: optional build inputs missing
 
   nativeBuildInputs =
     [
+      telepathy-glib # glib-genmarshal
       pkg-config
+      python3
       libxslt
       makeWrapper
     ]
