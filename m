From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] manager-io: init at 24.12.23.1999
Date: Wed, 25 Dec 2024 17:02:52 +0000
Message-ID: <368162.patch.b23aa24ee611@nixpkgs.nixlore.dev>
In-Reply-To: <368162@nixpkgs.nixlore.dev>
References: <368162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368162/commits/b23aa24ee6110f85ddd376293e5b940249f6afee
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manager-io/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/manager-io/package.nix b/pkgs/by-name/ma/manager-io/package.nix
index 9b4ead94fa62..a34fcd36308e 100644
--- a/pkgs/by-name/ma/manager-io/package.nix
+++ b/pkgs/by-name/ma/manager-io/package.nix
@@ -17,7 +17,7 @@ let
   name = "${pname}-${version}";
   src = fetchurl {
     url = "https://github.com/Manager-io/Manager/releases/download/${version}/Manager-linux-x64.AppImage";
-    hash = "sha256-RwpuI08w0lnP+2V4tiubw4wzc6ya6sAajJi4k5eUyzo=";
+    hash = "sha256-Q4bH1cFvZfNSOWGXmg/RAOtjK6u5p2iRfUrOvetnoOs=";
   };
 
   appimageContents = appimageTools.extract {
@@ -64,7 +64,7 @@ appimageTools.wrapType2 {
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
 
-  extraPkgs = [
+  extraPkgs = pkgs: [ 
     icu
     webkitgtk_6_0
     webkitgtk_4_0 # for older devices
