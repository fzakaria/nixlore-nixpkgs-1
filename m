From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-disk: fix missing libstdc++.so.6
Date: Fri, 21 Mar 2025 16:11:12 +0000
Message-ID: <391887.patch.eb6cf22e8ee7@nixpkgs.nixlore.dev>
In-Reply-To: <391887@nixpkgs.nixlore.dev>
References: <391887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391887/commits/eb6cf22e8ee7d1307705d8cac7c1f81b8135c2ca
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yandex-disk/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yandex-disk/package.nix b/pkgs/by-name/ya/yandex-disk/package.nix
index 95b2295835e8..c62d25c63aa0 100644
--- a/pkgs/by-name/ya/yandex-disk/package.nix
+++ b/pkgs/by-name/ya/yandex-disk/package.nix
@@ -14,7 +14,7 @@ let
     if stdenv.hostPlatform.is64bit then
       {
         arch = "x86_64";
-        gcclib = "${lib.getLib stdenv.cc.cc}/lib64";
+        gcclib = "${lib.getLib stdenv.cc.cc}/lib";
         sha256 = "sha256-HH/pLZmDr6m/B3e6MHafDGnNWR83oR2y1ijVMR/LOF0=";
         webarchive = "20220519080155";
       }
@@ -39,6 +39,10 @@ stdenv.mkDerivation rec {
     sha256 = p.sha256;
   };
 
+  buildInputs = [
+    zlib
+    stdenv.cc.cc
+  ];
   builder = writeText "builder.sh" ''
     mkdir -pv $out/bin
     mkdir -pv $out/share
