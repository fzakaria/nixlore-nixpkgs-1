From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trezord: fix build with Go 1.24
Date: Thu, 13 Mar 2025 20:04:36 +0000
Message-ID: <389628.patch.4da70bdbb232@nixpkgs.nixlore.dev>
In-Reply-To: <389628@nixpkgs.nixlore.dev>
References: <389628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389628/commits/4da70bdbb2324b93e233c2479657400fe7b97f9f
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/trezord/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/trezord/default.nix b/pkgs/servers/trezord/default.nix
index 0bfabf974e6e..7b4ea22faa13 100644
--- a/pkgs/servers/trezord/default.nix
+++ b/pkgs/servers/trezord/default.nix
@@ -25,10 +25,16 @@ buildGoModule rec {
   vendorHash = "sha256-wXgAmZEXdM4FcMCQbAs+ydXshCAMu7nl/yVv/3sqaXE=";
 
   patches = [
+    # fix build with Go 1.21 - https://github.com/trezor/trezord-go/pull/300
     (fetchpatch {
       url = "https://github.com/trezor/trezord-go/commit/616473d53a8ae49f1099e36ab05a2981a08fa606.patch";
       hash = "sha256-yKTwgqWr4L6XEPV85A6D1wpRdpef8hkIbl4LrRmOyuo=";
     })
+    # fix build with Go 1.24 - https://github.com/trezor/trezord-go/pull/305
+    (fetchpatch {
+      url = "https://github.com/trezor/trezord-go/commit/8ca9600d176bebf6cd2ad93ee9525a04059ee735.patch";
+      hash = "sha256-jW+x/FBFEIlRGTDHWF2Oj+05KmFLtFDGJwfYFx7yTv4=";
+    })
   ];
 
   propagatedBuildInputs =
