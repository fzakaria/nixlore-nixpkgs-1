From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libx86emu: fix cross compilation
Date: Tue, 03 Sep 2024 10:13:04 +0000
Message-ID: <339225.patch.b3c9ad0c6c00@nixpkgs.nixlore.dev>
In-Reply-To: <339225@nixpkgs.nixlore.dev>
References: <339225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339225/commits/b3c9ad0c6c003cbd97df201b91e4ec19a73c891d
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libx86emu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libx86emu/default.nix b/pkgs/development/libraries/libx86emu/default.nix
index c4df61bd22bb..4ace07d2cf0e 100644
--- a/pkgs/development/libraries/libx86emu/default.nix
+++ b/pkgs/development/libraries/libx86emu/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     substituteInPlace Makefile --replace "/usr" "/"
   '';
 
-  buildFlags = [ "shared" ];
+  buildFlags = [ "shared" "CC=${stdenv.cc.targetPrefix}cc" ];
   enableParallelBuilding = true;
 
   installFlags = [ "DESTDIR=$(out)" "LIBDIR=/lib" ];
