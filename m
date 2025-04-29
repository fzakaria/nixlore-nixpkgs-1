From: "Jeremie Charrier" <jeremie.charrier@proof.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubihsm-shell: fix build for Darwin
Date: Tue, 29 Apr 2025 17:28:24 +0000
Message-ID: <402868.patch.ac2df3eaeff6@nixpkgs.nixlore.dev>
In-Reply-To: <402868@nixpkgs.nixlore.dev>
References: <402868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402868/commits/ac2df3eaeff6b69536a8b57b905853bd2d43840d
X-GitHub-Login: frostevent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yubihsm-shell/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/yu/yubihsm-shell/package.nix b/pkgs/by-name/yu/yubihsm-shell/package.nix
index 58358991c087..2e67e464e636 100644
--- a/pkgs/by-name/yu/yubihsm-shell/package.nix
+++ b/pkgs/by-name/yu/yubihsm-shell/package.nix
@@ -62,10 +62,6 @@ stdenv.mkDerivation rec {
     NIX_CFLAGS_COMPILE="$(pkg-config --cflags libpcsclite) $NIX_CFLAGS_COMPILE"
   '';
 
-  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DDISABLE_LTO=ON"
-  ];
-
   # causes redefinition of _FORTIFY_SOURCE
   hardeningDisable = [ "fortify3" ];
 
@@ -75,6 +71,5 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ matthewcroughan ];
     license = licenses.asl20;
     platforms = platforms.all;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
