From: "Thomas Gebert" <thomas@gebert.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix lightworks by changing path load order.
Date: Sun, 10 Nov 2024 20:24:52 +0000
Message-ID: <355057.patch.ed331ebdcc2d@nixpkgs.nixlore.dev>
In-Reply-To: <355057@nixpkgs.nixlore.dev>
References: <355057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355057/commits/ed331ebdcc2d472e5f7bf14b0c84d100e069f1bc
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightworks/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lightworks/package.nix b/pkgs/by-name/li/lightworks/package.nix
index c803e906e2d8..5ecd39de3d93 100644
--- a/pkgs/by-name/li/lightworks/package.nix
+++ b/pkgs/by-name/li/lightworks/package.nix
@@ -93,7 +93,7 @@ let
         $out/lib/lightworks/ntcardvt
 
       wrapProgram $out/lib/lightworks/ntcardvt \
-        --prefix LD_LIBRARY_PATH : ${fullPath}:$out/lib/lightworks \
+        --prefix LD_LIBRARY_PATH : $out/lib/lightworks:${fullPath} \
         --set FONTCONFIG_FILE $out/lib/lightworks/fonts.conf
 
       cp -r usr/share $out/share
