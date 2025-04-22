From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clapper-unwrapped: fix cross compilation
Date: Tue, 22 Apr 2025 15:52:25 +0000
Message-ID: <400877.patch.ff1812f73cc5@nixpkgs.nixlore.dev>
In-Reply-To: <400877@nixpkgs.nixlore.dev>
References: <400877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400877/commits/ff1812f73cc59a2d902780018af2a57eae7edf68
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clapper-unwrapped/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clapper-unwrapped/package.nix b/pkgs/by-name/cl/clapper-unwrapped/package.nix
index 15b6030d8bdb..c5bc14eea542 100644
--- a/pkgs/by-name/cl/clapper-unwrapped/package.nix
+++ b/pkgs/by-name/cl/clapper-unwrapped/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     desktop-file-utils # for update-desktop-database
+    gtk4 # for gtk4-update-icon-cache
     shared-mime-info # for update-mime-database
     vala
   ];
@@ -69,7 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   preFixup = ''
     mkdir -p $out/share/gsettings-schemas
-    cp -r $lib/share/gsettings-schemas/clapper-unwrapped-$version $out/share/gsettings-schemas/clapper-$version
+    # alias clapper-unwrapped schemas to also provide clapper schemas.
+    # the precise schema patch can vary based on host platform.
+    schemas=$(basename $lib/share/gsettings-schemas/clapper-unwrapped-*)
+    cp -r $lib/share/gsettings-schemas/$schemas $out/share/gsettings-schemas/''${schemas/clapper-unwrapped-/clapper-}
   '';
 
   meta = {
