From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bilibili: switch to electron_30-bin
Date: Fri, 25 Oct 2024 00:51:22 +0000
Message-ID: <351057.patch.a6e93704f9d9@nixpkgs.nixlore.dev>
In-Reply-To: <351057@nixpkgs.nixlore.dev>
References: <351057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351057/commits/a6e93704f9d9f53ece7dd9b9f941badfb1c71204
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bilibili/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
index 14b3e0348370..ae2bd92f7d32 100644
--- a/pkgs/by-name/bi/bilibili/package.nix
+++ b/pkgs/by-name/bi/bilibili/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  electron_30,
+  electron_30-bin,
   dpkg,
   makeWrapper,
   commandLineArgs ? "",
@@ -43,7 +43,7 @@ stdenv.mkDerivation {
     cp -r usr/share $out/share
     sed -i "s|Exec=.*|Exec=$out/bin/bilibili|" $out/share/applications/*.desktop
     cp -r opt/apps/io.github.msojocs.bilibili/files/bin/app $out/opt
-    makeWrapper ${lib.getExe electron_30} $out/bin/bilibili \
+    makeWrapper ${lib.getExe electron_30-bin} $out/bin/bilibili \
       --argv0 "bilibili" \
       --add-flags "$out/opt/app.asar" \
       --add-flags ${lib.escapeShellArg commandLineArgs}
