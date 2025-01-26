From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkit: fix building with clang
Date: Sun, 26 Jan 2025 06:17:44 +0000
Message-ID: <376893.patch.ca99bf0a4970@nixpkgs.nixlore.dev>
In-Reply-To: <376893@nixpkgs.nixlore.dev>
References: <376893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376893/commits/ca99bf0a497013292a76b355549d3793169da25a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polkit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/polkit/package.nix b/pkgs/by-name/po/polkit/package.nix
index 9ceb10a5bc2d..a02a4dbbc1c1 100644
--- a/pkgs/by-name/po/polkit/package.nix
+++ b/pkgs/by-name/po/polkit/package.nix
@@ -141,7 +141,7 @@ stdenv.mkDerivation rec {
       # location using DESTDIR and then move it to proper one in postInstall.
       DESTDIR = "dest";
     }
-    // lib.optionalAttrs stdenv.cc.isGNU {
+    // lib.optionalAttrs (stdenv.cc.isGNU || stdenv.cc.isClang) {
       NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
     };
 
