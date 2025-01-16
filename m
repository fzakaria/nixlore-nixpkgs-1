From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libskk: fix cross build
Date: Thu, 16 Jan 2025 08:42:42 +0000
Message-ID: <374251.patch.021b5ba349a8@nixpkgs.nixlore.dev>
In-Reply-To: <374251@nixpkgs.nixlore.dev>
References: <374251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374251/commits/021b5ba349a808b1ba6a8042e28e1c0e5e829906
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures the proper configureFlags are passed to autogen.sh
---
 pkgs/by-name/li/libskk/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libskk/package.nix b/pkgs/by-name/li/libskk/package.nix
index 6ef8dcbe86f3..236ffc1dc025 100644
--- a/pkgs/by-name/li/libskk/package.nix
+++ b/pkgs/by-name/li/libskk/package.nix
@@ -55,9 +55,7 @@ stdenv.mkDerivation rec {
     json-glib
   ];
 
-  preConfigure = ''
-    ./autogen.sh
-  '';
+  configureScript = "./autogen.sh";
 
   # link SKK-JISYO.L from skkdicts for the bundled tool `skk`
   preInstall = ''
