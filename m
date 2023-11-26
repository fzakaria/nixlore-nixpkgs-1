From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fnott: remove `with lib;`
Date: Sun, 26 Nov 2023 16:14:32 +0000
Message-ID: <270182.patch.9fe386e214b2@nixpkgs.nixlore.dev>
In-Reply-To: <270182@nixpkgs.nixlore.dev>
References: <270182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270182/commits/9fe386e214b2c030f711f3632316f5a1c51f3073
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fnott/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/fnott/default.nix b/pkgs/applications/misc/fnott/default.nix
index c54bd435526b..e170e3c524b1 100644
--- a/pkgs/applications/misc/fnott/default.nix
+++ b/pkgs/applications/misc/fnott/default.nix
@@ -51,12 +51,12 @@ stdenv.mkDerivation rec {
     fcft
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://codeberg.org/dnkl/fnott";
     description = "Keyboard driven and lightweight Wayland notification daemon for wlroots-based compositors";
-    license = with licenses; [ mit zlib ];
-    maintainers = with maintainers; [ polykernel ];
+    license = with lib.licenses; [ mit zlib ];
+    maintainers = with lib.maintainers; [ polykernel ];
     mainProgram = "fnott";
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
