From: =?utf-8?q?Y=C7=94ch=C4=93n_Gu=C5=8D_=E9=83=AD=E5=AE=87=E7=90=9B?= <yguo@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texworks: add qtwayland as dependency
Date: Tue, 14 Nov 2023 10:53:24 +0000
Message-ID: <267427.patch.a5934c1de629@nixpkgs.nixlore.dev>
In-Reply-To: <267427@nixpkgs.nixlore.dev>
References: <267427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267427/commits/a5934c1de62924a699eefd56ab169d13a7c9a39a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yǔchēn Guō 郭宇琛 <yguo@posteo.net>
---
 pkgs/applications/editors/texworks/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/texworks/default.nix b/pkgs/applications/editors/texworks/default.nix
index 72db4262c877..b27ab8bbb69b 100644
--- a/pkgs/applications/editors/texworks/default.nix
+++ b/pkgs/applications/editors/texworks/default.nix
@@ -8,6 +8,7 @@
 , poppler
 , qt5compat
 , qttools
+, qtwayland
 , withLua ? true, lua
 , withPython ? true, python3 }:
 
@@ -36,7 +37,8 @@ stdenv.mkDerivation rec {
     qt5compat
     qttools
   ] ++ lib.optional withLua lua
-    ++ lib.optional withPython python3;
+    ++ lib.optional withPython python3
+    ++ lib.optional stdenv.isLinux qtwayland;
 
   cmakeFlags = [
     "-DQT_DEFAULT_MAJOR_VERSION=6"
