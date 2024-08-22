From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alephone: 1.8.1 -> 1.10
Date: Thu, 22 Aug 2024 17:34:28 +0000
Message-ID: <336585.patch.8d5096d8ff9b@nixpkgs.nixlore.dev>
In-Reply-To: <336585@nixpkgs.nixlore.dev>
References: <336585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336585/commits/8d5096d8ff9b59081ab4c6886e820b019c7400b1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaning up after my upstreamed patch.
---
 pkgs/by-name/al/alephone/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/al/alephone/package.nix b/pkgs/by-name/al/alephone/package.nix
index 79a228259960..8a02d0c2fef7 100644
--- a/pkgs/by-name/al/alephone/package.nix
+++ b/pkgs/by-name/al/alephone/package.nix
@@ -38,26 +38,17 @@ stdenv.mkDerivation (finalAttrs: {
     "icons"
   ];
   pname = "alephone";
-  version = "1.8.1";
+  version = "1.10";
 
   src = fetchurl {
     url =
       let
-        date = "20240513";
+        date = "20240822";
       in
       "https://github.com/Aleph-One-Marathon/alephone/releases/download/release-${date}/AlephOne-${date}.tar.bz2";
-    sha256 = "sha256-IUvMfG4jtN/QXq4DQIDuI0+Bl3MSSwDGKOyjfcRWgvE=";
+    hash = "sha256-Es2Uo0RIJHYeO/60XiHVLJe9Eoan8DREtAI2KGjuLaM=";
   };
 
-  patches = [
-    # Fix build with miniupnpc 2.2.8
-    # https://github.com/Aleph-One-Marathon/alephone/pull/503
-    (fetchpatch2 {
-      url = "https://github.com/Aleph-One-Marathon/alephone/commit/e25c4bc1ac02619e811b8f19bf4c2f617550e124.patch?full_index=1";
-      hash = "sha256-BFLLSTjNl/+/kVb+t6EyW1jhAlKN/G+Q99TICV9VHOY=";
-    })
-  ];
-
   nativeBuildInputs = [
     pkg-config
     icoutils
