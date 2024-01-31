From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tests.buildFHSEnv.libtinfo: simplify using libtinfo
Date: Wed, 31 Jan 2024 19:55:53 +0000
Message-ID: <285347.patch.c3b147d34ae9@nixpkgs.nixlore.dev>
In-Reply-To: <285347@nixpkgs.nixlore.dev>
References: <285347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285347/commits/c3b147d34ae9eb7032c2bb644606be3d0dce7020
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/buildFHSEnv/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/test/buildFHSEnv/default.nix b/pkgs/test/buildFHSEnv/default.nix
index 0a355e1aeeac..5ded03ea1f99 100644
--- a/pkgs/test/buildFHSEnv/default.nix
+++ b/pkgs/test/buildFHSEnv/default.nix
@@ -63,13 +63,8 @@ in {
   libtinfo = makeSharedObjectTest (getSharedObjectFromDebian "libedit.so.2.0.70" (fetchurl {
     url = "mirror://debian/pool/main/libe/libedit/libedit2_3.1-20221030-2_amd64.deb";
     hash = "sha256-HPFKvycW0yedsS0GV6VzfPcAdKHnHTvfcyBmJePInOY=";
-  })) (p: let
-    ncurses' = p.ncurses.overrideAttrs (old: {
-      configureFlags = old.configureFlags ++ [ "--with-termlib" ];
-      postFixup = "";
-    });
-  in [
-    (ncurses'.override { unicodeSupport = false; })
+  })) (p: [
+    p.libtinfo
     p.libbsd
   ]);
 
