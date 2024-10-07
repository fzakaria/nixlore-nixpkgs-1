From: "Charles" <github@charleslanglois.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Build sngrep with SSL support
Date: Mon, 07 Oct 2024 00:24:30 +0000
Message-ID: <346973.patch.8f2d6af1a899@nixpkgs.nixlore.dev>
In-Reply-To: <346973@nixpkgs.nixlore.dev>
References: <346973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346973/commits/8f2d6af1a8990b28460ae31137c31b9939d85a0b
X-GitHub-Login: DrPyser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add configure argument to build sngrep against openssl for SSL connection sniffing support
---
 pkgs/applications/networking/sniffers/sngrep/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/sniffers/sngrep/default.nix b/pkgs/applications/networking/sniffers/sngrep/default.nix
index f1661582549e..1e841d10327f 100644
--- a/pkgs/applications/networking/sniffers/sngrep/default.nix
+++ b/pkgs/applications/networking/sniffers/sngrep/default.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
     "--enable-unicode"
     "--enable-ipv6"
     "--enable-eep"
+    "--with-openssl"
   ];
 
   preConfigure = ''
