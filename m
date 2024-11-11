From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] adns: use `finalAttrs`
Date: Mon, 11 Nov 2024 10:17:41 +0000
Message-ID: <355171.patch.bf65989fe97f@nixpkgs.nixlore.dev>
In-Reply-To: <355171@nixpkgs.nixlore.dev>
References: <355171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355171/commits/bf65989fe97f87f6ceb896a5384482566211891a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adns/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ad/adns/package.nix b/pkgs/by-name/ad/adns/package.nix
index 22088853570a..f956cea6be2a 100644
--- a/pkgs/by-name/ad/adns/package.nix
+++ b/pkgs/by-name/ad/adns/package.nix
@@ -6,14 +6,14 @@
   gitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "adns";
   version = "1.6.1";
 
   src = fetchurl {
     urls = [
-      "https://www.chiark.greenend.org.uk/~ian/adns/ftp/adns-${version}.tar.gz"
-      "mirror://gnu/adns/adns-${version}.tar.gz"
+      "https://www.chiark.greenend.org.uk/~ian/adns/ftp/adns-${finalAttrs.version}.tar.gz"
+      "mirror://gnu/adns/adns-${finalAttrs.version}.tar.gz"
     ];
     hash = "sha256-cTizeJt1Br1oP0UdT32FMHepGAO3s12G7GZ/D5zUAc0=";
   };
@@ -61,4 +61,4 @@ stdenv.mkDerivation rec {
 
     platforms = platforms.unix;
   };
-}
+})
