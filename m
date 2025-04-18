From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fityk: fix build
Date: Fri, 18 Apr 2025 00:17:05 +0000
Message-ID: <399623.patch.5fc00ecac429@nixpkgs.nixlore.dev>
In-Reply-To: <399623@nixpkgs.nixlore.dev>
References: <399623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399623/commits/5fc00ecac429b2f783ab60a9230afa54477a5562
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails with boost 187, pinning to 186 it is.
---
 pkgs/by-name/fi/fityk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fityk/package.nix b/pkgs/by-name/fi/fityk/package.nix
index b20eb0ea4a3e..0793e847e9a8 100644
--- a/pkgs/by-name/fi/fityk/package.nix
+++ b/pkgs/by-name/fi/fityk/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   wxGTK32,
-  boost,
+  boost186,
   lua,
   zlib,
   bzip2,
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     wxGTK32
-    boost
+    boost186
     lua
     zlib
     bzip2
