From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] mfc465cnlpr: convert to fetchdeb
Date: Mon, 25 Nov 2024 23:30:13 +0000
Message-ID: <359152.patch.7133e57b955f@nixpkgs.nixlore.dev>
In-Reply-To: <359152@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152/commits/7133e57b955f58731a7e94361452865e7bbe1e44
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mf/mfc465cnlpr/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mf/mfc465cnlpr/package.nix b/pkgs/by-name/mf/mfc465cnlpr/package.nix
index dc0be00a6932..ee1ea169adb2 100644
--- a/pkgs/by-name/mf/mfc465cnlpr/package.nix
+++ b/pkgs/by-name/mf/mfc465cnlpr/package.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, fetchurl
+, fetchdeb
 , dpkg
 , makeWrapper
 , coreutils
@@ -15,23 +15,21 @@ stdenv.mkDerivation rec {
   pname = "mfc465cnlpr";
   version = "1.0.1-1";
 
-  src = fetchurl {
+  src = fetchdeb {
     url = "https://download.brother.com/welcome/dlf006132/${pname}-${version}.i386.deb";
-    sha256 = "cfe0289510bf36bee6014286ea78b1ebc6bbb948dbfd3aee02f0664a7743f99b";
+    hash = "sha256-nozCSZyoqJSpbaW0klO2Xb61Uvj9xUsZJvEfd5eZT+A=";
   };
 
-  unpackPhase = ''
-    dpkg-deb -x $src $out
-  '';
-
   nativeBuildInputs = [
-    dpkg
     makeWrapper
   ];
 
   dontBuild = true;
 
   installPhase = ''
+    mkdir -p $out
+    cp -r . $out/.
+
     dir=$out/usr/local/Brother/Printer/mfc465cn
     patchelf --set-interpreter ${pkgsi686Linux.glibc.out}/lib/ld-linux.so.2 $dir/lpd/brmfc465cnfilter
     wrapProgram $dir/inf/setupPrintcapij \
