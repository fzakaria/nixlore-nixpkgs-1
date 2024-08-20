From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/85] xjobs: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 23:30:17 +0000
Message-ID: <336195.patch.650a1b4c9344@nixpkgs.nixlore.dev>
In-Reply-To: <336195@nixpkgs.nixlore.dev>
References: <336195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336195/commits/650a1b4c9344aaff60d06334bc39eeab0ff3f477
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/xjobs/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/xjobs/default.nix b/pkgs/tools/misc/xjobs/default.nix
index 78e030c2e049..d2c5a44df521 100644
--- a/pkgs/tools/misc/xjobs/default.nix
+++ b/pkgs/tools/misc/xjobs/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   version = "20200726";
 
   src = fetchurl {
-    url = "mirror://sourceforge//xjobs/files/${pname}-${version}.tgz";
+    url = "mirror://sourceforge//xjobs/files/xjobs-${version}.tgz";
     sha256 = "0ay6gn43pnm7r1jamwgpycl67bjg5n87ncl27jb01w2x6x70z0i3";
   };
 
@@ -22,16 +22,16 @@ stdenv.mkDerivation rec {
 
   checkPhase = ''
     runHook preCheck
-    ./${pname} -V
+    ./xjobs -V
     runHook postCheck
   '';
 
   installPhase = ''
     runHook preInstall
     mkdir -p $out/{bin,etc}
-    install -m755 ${pname} $out/bin/${pname}
-    install -m644 ${pname}.rc $out/etc/${pname}.rc
-    installManPage ${pname}.1
+    install -m755 xjobs $out/bin/xjobs
+    install -m644 xjobs.rc $out/etc/xjobs.rc
+    installManPage xjobs.1
     runHook postInstall
   '';
 
