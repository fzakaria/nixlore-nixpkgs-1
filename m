From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] immersed-vr: cleanup
Date: Fri, 23 Feb 2024 14:00:00 +0000
Message-ID: <290893.patch.6fc76199dcbc@nixpkgs.nixlore.dev>
In-Reply-To: <290893@nixpkgs.nixlore.dev>
References: <290893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290893/commits/6fc76199dcbc53ce9c01400f2fef5b01c15539df
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immersed-vr/darwin.nix  | 5 ++++-
 pkgs/by-name/im/immersed-vr/linux.nix   | 3 +--
 pkgs/by-name/im/immersed-vr/package.nix | 2 --
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/im/immersed-vr/darwin.nix b/pkgs/by-name/im/immersed-vr/darwin.nix
index 68d3cfb1d712..c43d92ccfda1 100644
--- a/pkgs/by-name/im/immersed-vr/darwin.nix
+++ b/pkgs/by-name/im/immersed-vr/darwin.nix
@@ -3,7 +3,6 @@
 , version
 , src
 , meta
-, unzip
 , undmg
 }:
 
@@ -15,8 +14,12 @@ stdenv.mkDerivation {
   sourceRoot = ".";
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/Applications
     cp -r *.app $out/Applications
+
+    runHook postInstall
   '';
 
   # Immersed is notarized.
diff --git a/pkgs/by-name/im/immersed-vr/linux.nix b/pkgs/by-name/im/immersed-vr/linux.nix
index c5c4ef8cef90..fa4332e9146c 100644
--- a/pkgs/by-name/im/immersed-vr/linux.nix
+++ b/pkgs/by-name/im/immersed-vr/linux.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, pname
+{ pname
 , version
 , src
 , meta
diff --git a/pkgs/by-name/im/immersed-vr/package.nix b/pkgs/by-name/im/immersed-vr/package.nix
index ae85f3ac2272..f9968e4485c3 100644
--- a/pkgs/by-name/im/immersed-vr/package.nix
+++ b/pkgs/by-name/im/immersed-vr/package.nix
@@ -7,14 +7,12 @@
 let
   pname = "immersed-vr";
   version = "9.10";
-  name = "${pname}-${version}";
 
   sources = rec {
     x86_64-linux = {
       url = "https://web.archive.org/web/20240210075929/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
       hash = "sha256-Mx8UnV4fZSebj9ah650ZqsL/EIJpM6jl8tYmXJZiJpA=";
     };
-    aarch64-linux = x86_64-linux;
     x86_64-darwin = {
       url = "https://web.archive.org/web/20240210075929/https://static.immersed.com/dl/Immersed.dmg";
       hash = "sha256-CR2KylovlS7zerZIEScnadm4+ENNhib5QnS6z5Ihv1Y=";
