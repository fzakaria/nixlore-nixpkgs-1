From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] doas-keepenv: refactor
Date: Tue, 06 May 2025 17:25:36 +0000
Message-ID: <404690.patch.d6419f032bcb@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/d6419f032bcb1872fa01ec1111f9f55d8d6ed109
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doas-keepenv/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index 4edb48451db0..f673965b9498 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -5,13 +5,14 @@
   coreutils,
   doas,
   makeWrapper,
+  fetchurl
 }:
 
 stdenv.mkDerivation rec {
   pname = "doas-keepenv";
   version = "1.0-1";
 
-  src = fetchTarball {
+  src = fetchurl {
     url = "https://github.com/stas-badzi/doas-keepenv/archive/refs/tags/1.0.tar.gz";
     sha256 = "sha256:15xh3dgw78v6mfgkqv6mphpw0bxxbg7jqrpkb4y5151a9xjc9962";
   };
@@ -27,6 +28,10 @@ stdenv.mkDerivation rec {
     makeWrapper
   ];
 
+  buildPhase = ''
+
+  '';
+
   installPhase = ''
     mkdir -p $out/bin/ $out/share/licenses/doas-keepenv $out/share/doc/doas-keepenv
     install -m 755 doas-keepenv $out/bin
