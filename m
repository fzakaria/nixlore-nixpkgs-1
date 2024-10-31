From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fastfetch: apple-sdk_11 -> apple-sdk_15
Date: Thu, 31 Oct 2024 14:40:07 +0000
Message-ID: <352623.patch.aeeb4c2f57db@nixpkgs.nixlore.dev>
In-Reply-To: <352623@nixpkgs.nixlore.dev>
References: <352623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352623/commits/aeeb4c2f57db30ef16938d08c0c2972c1455fc20
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uses ifdefs and @available checks for SDK features so bump to
latest SDK and set minimum.
---
 pkgs/by-name/fa/fastfetch/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
index e80dd03e2c78..38b1c3f9c5b9 100644
--- a/pkgs/by-name/fa/fastfetch/package.nix
+++ b/pkgs/by-name/fa/fastfetch/package.nix
@@ -2,10 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  apple-sdk_11,
+  apple-sdk_15,
   chafa,
   cmake,
-  darwinMinVersionHook,
   dbus,
   dconf,
   ddcutil,
@@ -103,9 +102,8 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals (x11Support && (!stdenv.hostPlatform.isDarwin)) [ xfce.xfconf ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin ([
-      apple-sdk_11
+      apple-sdk_15
       moltenvk
-      (darwinMinVersionHook "10.13")
     ]);
 
   cmakeFlags =
