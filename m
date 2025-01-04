From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wxSVG: use new apple sdk pattern
Date: Sat, 04 Jan 2025 18:39:27 +0000
Message-ID: <370933.patch.e7c609844514@nixpkgs.nixlore.dev>
In-Reply-To: <370933@nixpkgs.nixlore.dev>
References: <370933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370933/commits/e7c6098445142f71ddd3737f3cdd7c3af5935670
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxSVG/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/wx/wxSVG/package.nix b/pkgs/by-name/wx/wxSVG/package.nix
index 5bb4c86f434c..207a3a3f704e 100644
--- a/pkgs/by-name/wx/wxSVG/package.nix
+++ b/pkgs/by-name/wx/wxSVG/package.nix
@@ -9,12 +9,8 @@
   pango,
   pkg-config,
   wxGTK32,
-  darwin,
 }:
 
-let
-  inherit (darwin.apple_sdk.frameworks) Cocoa;
-in
 stdenv.mkDerivation rec {
   pname = "wxSVG";
   version = "1.5.25";
@@ -41,7 +37,7 @@ stdenv.mkDerivation rec {
     libexif
     pango
     wxGTK32
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin Cocoa;
+  ];
 
   enableParallelBuilding = true;
 
