From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] netris: fix non-gcc builds
Date: Thu, 05 Dec 2024 09:59:13 +0000
Message-ID: <362028.patch.376dcb7b2607@nixpkgs.nixlore.dev>
In-Reply-To: <362028@nixpkgs.nixlore.dev>
References: <362028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362028/commits/376dcb7b2607f7b0beb1c8f393a8437f421f6520
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netris/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netris/package.nix b/pkgs/by-name/ne/netris/package.nix
index 2c5fbb39126f..a1da31af70b2 100644
--- a/pkgs/by-name/ne/netris/package.nix
+++ b/pkgs/by-name/ne/netris/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation {
   configureScript = "./Configure";
   dontAddPrefix = true;
 
+  configureFlags = [
+    "--cc" "${stdenv.cc.targetPrefix}cc"
+  ];
+
   installPhase = ''
     mkdir -p $out/bin
     cp ./netris $out/bin
@@ -33,6 +37,6 @@ stdenv.mkDerivation {
     mainProgram = "netris";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ patryk27 ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
