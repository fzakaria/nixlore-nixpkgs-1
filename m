From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ciscoPacketTracer7: fix fhsenv version
Date: Sun, 01 Dec 2024 22:12:34 +0000
Message-ID: <360887.patch.5789cc9dedc5@nixpkgs.nixlore.dev>
In-Reply-To: <360887@nixpkgs.nixlore.dev>
References: <360887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360887/commits/5789cc9dedc55154343dc7bae462869d41323bf7
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/ciscoPacketTracer7/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
index 5b29306396c0..b4faca4118f2 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
@@ -13,7 +13,7 @@ let
   version = "7.3.1";
 
   ptFiles = stdenv.mkDerivation {
-    name = "PacketTracer7drv";
+    pname = "PacketTracer7drv";
     inherit version;
 
     dontUnpack = true;
@@ -41,7 +41,8 @@ let
   };
 
   fhs = buildFHSEnv {
-    name = "packettracer7";
+    pname = "packettracer7";
+    inherit version;
     runScript = "${ptFiles}/bin/packettracer7";
 
     targetPkgs = pkgs: with pkgs; [
