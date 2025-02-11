From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] libguestfs: remove hydra opt-out and add comment about updating the package
Date: Tue, 11 Feb 2025 16:59:32 +0000
Message-ID: <381224.patch.afded69f04eb@nixpkgs.nixlore.dev>
In-Reply-To: <381224@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224/commits/afded69f04eb63b86013c248abf2d3634d026ef1
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libguestfs/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index ecbb87efc22c..757f7394294d 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -47,6 +47,11 @@ assert appliance == null || lib.isDerivation appliance;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libguestfs";
+
+  # It is advisable to keep the `libguestfs` and `libguestfs-appliance-debian`
+  # packages in sync to prevent issues like https://github.com/NixOS/nixpkgs/issues/280881.
+  # In particular, this package should be updated only after the update in
+  # question lands in Debian testing (see `libguestfs-appliance-debian` package).
   version = "1.54.1";
 
   src = fetchurl {
@@ -195,7 +200,5 @@ stdenv.mkDerivation (finalAttrs: {
       lukts30
     ];
     platforms = lib.platforms.linux;
-    # this is to avoid "output size exceeded"
-    hydraPlatforms = if appliance != null then appliance.meta.hydraPlatforms else lib.platforms.linux;
   };
 })
