From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] spectrwm: use top-level X11 libs instead of `xorg` namespace
Date: Sun, 01 Jun 2025 08:02:37 +0000
Message-ID: <412860.patch.93db879a757d@nixpkgs.nixlore.dev>
In-Reply-To: <412860@nixpkgs.nixlore.dev>
References: <412860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412860/commits/93db879a757dd6d90e8bcb396f15ec3baa13ad4e
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spectrwm/package.nix | 31 +++++++++++++++-------------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sp/spectrwm/package.nix b/pkgs/by-name/sp/spectrwm/package.nix
index 09c5b19b7ced..0d10ca3db84a 100644
--- a/pkgs/by-name/sp/spectrwm/package.nix
+++ b/pkgs/by-name/sp/spectrwm/package.nix
@@ -4,7 +4,13 @@
   fetchFromGitHub,
   libbsd,
   pkg-config,
-  xorg,
+  libXrandr,
+  libXcursor,
+  libXft,
+  libXt,
+  xcbutil,
+  xcbutilkeysyms,
+  xcbutilwm,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,19 +25,16 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = (
-    with xorg;
-    [
-      libXrandr
-      libXcursor
-      libXft
-      libXt
-      xcbutil
-      xcbutilkeysyms
-      xcbutilwm
-    ]
-    ++ [ libbsd ]
-  );
+  buildInputs = [
+    libXrandr
+    libXcursor
+    libXft
+    libXt
+    xcbutil
+    xcbutilkeysyms
+    xcbutilwm
+    libbsd
+  ];
 
   prePatch =
     let
