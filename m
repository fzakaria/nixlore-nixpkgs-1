From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mpvc: 1.3 -> 1.4-unstable-2024-07-09
Date: Mon, 05 Feb 2024 23:36:00 +0000
Message-ID: <286590.patch.3ce1e066be9d@nixpkgs.nixlore.dev>
In-Reply-To: <286590@nixpkgs.nixlore.dev>
References: <286590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286590/commits/3ce1e066be9d2d273c654dd2f8823230c94fb11a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Using a new repo because it has more updates;
- Using master tip instead of tagged release because, well, 1.5 does not exist
and the latest versions are `1.5-<some audio-related word>`.
- Adding myself as maintainer
---
 pkgs/by-name/mp/mpvc/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mp/mpvc/package.nix b/pkgs/by-name/mp/mpvc/package.nix
index ccef34088b98..2bb7039f5ee1 100644
--- a/pkgs/by-name/mp/mpvc/package.nix
+++ b/pkgs/by-name/mp/mpvc/package.nix
@@ -9,19 +9,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpvc";
-  version = "1.3";
+  version = "1.4-unstable-2024-07-09";
 
   src = fetchFromGitHub {
-    owner = "lwilletts";
+    owner = "gmt4";
     repo = "mpvc";
-    rev = finalAttrs.version;
-    hash = "sha256-wPETEG0BtNBEj3ZyP70byLzIP+NMUKbnjQ+kdvrvK3s=";
+    rev = "966156dacd026cde220951d41c4ac5915cd6ad64";
+    hash = "sha256-/M3xOb0trUaxJGXmV2+sOCbrHGyP4jpyo+S/oBoDkO0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
 
   buildInputs = [ socat ];
 
+  outputs = [ "out" "doc" ];
+
   makeFlags = [ "PREFIX=$(out)" ];
 
   installFlags = [ "PREFIX=$(out)" ];
@@ -32,12 +34,18 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram $out/bin/mpvc --prefix PATH : "${lib.getBin socat}/"
   '';
 
+  # This is not Archlinux :)
+  postFixup = ''
+    rm -r $out/share/licenses
+    rmdir $out/share || true
+  '';
+
   meta = {
-    homepage = "https://github.com/lwilletts/mpvc";
+    homepage = "https://github.com/gmt4/mpvc";
     description = "Mpc-like control interface for mpv";
     license = lib.licenses.mit;
     mainProgram = "mpvc";
-    maintainers = with lib.maintainers; [ neeasade ];
+    maintainers = with lib.maintainers; [ AndersonTorres neeasade ];
     platforms = lib.platforms.linux;
   };
 })
