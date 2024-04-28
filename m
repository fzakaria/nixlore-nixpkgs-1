From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rsdkv4: remove DLC
Date: Sun, 28 Apr 2024 03:18:31 +0000
Message-ID: <307384.patch.7cf547a2bbff@nixpkgs.nixlore.dev>
In-Reply-To: <307384@nixpkgs.nixlore.dev>
References: <307384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307384/commits/7cf547a2bbffe6a9183c63cfe8154b38b3976d48
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license of the project requires we don't redistribute DLC
unlocking builds.
---
 pkgs/by-name/rs/rsdkv4/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rs/rsdkv4/package.nix b/pkgs/by-name/rs/rsdkv4/package.nix
index 91cfed83d9ab..863cc6a52ddf 100644
--- a/pkgs/by-name/rs/rsdkv4/package.nix
+++ b/pkgs/by-name/rs/rsdkv4/package.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ glew SDL2 libvorbis libXcursor libXext libXScrnSaver libXrandr libXi libXfixes ];
 
+  makeFlags = [ "RETRO_DISABLE_PLUS=1" ];
   installFlags = [ "prefix=$(out)" ];
 
   meta = {
