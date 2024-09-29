From: "Jan Olencki" <jan@olencki.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starpls-bin: fix linking on Linux
Date: Sun, 29 Sep 2024 15:52:08 +0000
Message-ID: <345315.patch.734b7fff35bc@nixpkgs.nixlore.dev>
In-Reply-To: <345315@nixpkgs.nixlore.dev>
References: <345315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345315/commits/734b7fff35bc67fa17e331d8bb4393661e47d8c8
X-GitHub-Login: JanOlencki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starpls-bin/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/starpls-bin/package.nix b/pkgs/by-name/st/starpls-bin/package.nix
index c6106ebd6126..ada91ae6bc42 100644
--- a/pkgs/by-name/st/starpls-bin/package.nix
+++ b/pkgs/by-name/st/starpls-bin/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, fetchurl, autoPatchelfHook }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "starpls-bin";
@@ -19,6 +19,14 @@ stdenv.mkDerivation (finalAttrs: {
   dontConfigure = true;
   dontBuild = true;
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isElf [
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isElf [
+    stdenv.cc.cc.lib
+  ];
+
   installPhase = ''
     install -D $src $out/bin/starpls
   '';
