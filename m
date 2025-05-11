From: "Anderson Torres" <anderson.torres.8519@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uget: remove null references
Date: Sun, 11 May 2025 20:03:33 +0000
Message-ID: <406261.patch.cefb0002bbd3@nixpkgs.nixlore.dev>
In-Reply-To: <406261@nixpkgs.nixlore.dev>
References: <406261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406261/commits/cefb0002bbd3d5ece3736a46e6f8e7e5bd2fe16a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/uget/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ug/uget/package.nix b/pkgs/by-name/ug/uget/package.nix
index fd90e58161b1..3c46d5741cef 100644
--- a/pkgs/by-name/ug/uget/package.nix
+++ b/pkgs/by-name/ug/uget/package.nix
@@ -12,7 +12,9 @@
   gtk3,
   dconf,
   wrapGAppsHook3,
-  aria2 ? null,
+  aria2,
+  # Boolean guards
+  aria2Support ? true,
 }:
 
 stdenv.mkDerivation rec {
@@ -51,13 +53,11 @@ stdenv.mkDerivation rec {
       gst-plugins-base
       gst-plugins-good
     ])
-    ++ (lib.optional (aria2 != null) aria2);
+    ++ (lib.optional aria2Support aria2);
 
   enableParallelBuilding = true;
 
-  preFixup = lib.optionalString (
-    aria2 != null
-  ) ''gappsWrapperArgs+=(--suffix PATH : "${aria2}/bin")'';
+  preFixup = lib.optionalString aria2Support ''gappsWrapperArgs+=(--suffix PATH : "${aria2}/bin")'';
 
   meta = with lib; {
     description = "Download manager using GTK and libcurl";
