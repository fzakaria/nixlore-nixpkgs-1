From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomacs: support more formats
Date: Wed, 28 Aug 2024 09:04:06 +0000
Message-ID: <337901.patch.80c970d69db6@nixpkgs.nixlore.dev>
In-Reply-To: <337901@nixpkgs.nixlore.dev>
References: <337901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337901/commits/80c970d69db621a1094e61aea122adcd53a74a76
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds support for formats like AVIF, HEIF, JPEG XL, and others.
---
 pkgs/by-name/no/nomacs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/no/nomacs/package.nix b/pkgs/by-name/no/nomacs/package.nix
index 6e03d7397fb7..a5f17f4b365b 100644
--- a/pkgs/by-name/no/nomacs/package.nix
+++ b/pkgs/by-name/no/nomacs/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     # see: https://github.com/NixOS/nixpkgs/pull/314186#issuecomment-2129974277
     (lib.getOutput "cxxdev" opencv4)
   ] ++ (with libsForQt5; [
+    kimageformats
     qtbase
     qtimageformats
     qtsvg
