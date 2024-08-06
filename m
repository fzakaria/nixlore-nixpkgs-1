From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] bilibili: switch to electron_30
Date: Tue, 06 Aug 2024 14:00:48 +0000
Message-ID: <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
In-Reply-To: <332733@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733/commits/c671a808fedf18c4fac6f4057547ffc1ce765517
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bilibili/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
index b66c25485736..14b3e0348370 100644
--- a/pkgs/by-name/bi/bilibili/package.nix
+++ b/pkgs/by-name/bi/bilibili/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  electron,
+  electron_30,
   dpkg,
   makeWrapper,
   commandLineArgs ? "",
@@ -24,8 +24,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "bilibili";
-  inherit src;
-  inherit version;
+  inherit src version;
   unpackPhase = ''
     runHook preUnpack
     dpkg -x $src ./
@@ -44,7 +43,7 @@ stdenv.mkDerivation {
     cp -r usr/share $out/share
     sed -i "s|Exec=.*|Exec=$out/bin/bilibili|" $out/share/applications/*.desktop
     cp -r opt/apps/io.github.msojocs.bilibili/files/bin/app $out/opt
-    makeWrapper ${electron}/bin/electron $out/bin/bilibili \
+    makeWrapper ${lib.getExe electron_30} $out/bin/bilibili \
       --argv0 "bilibili" \
       --add-flags "$out/opt/app.asar" \
       --add-flags ${lib.escapeShellArg commandLineArgs}
