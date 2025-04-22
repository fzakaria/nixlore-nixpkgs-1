From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rPackages.trigger: fix build
Date: Tue, 22 Apr 2025 20:22:59 +0000
Message-ID: <400924.patch.0c0a3ab35cf0@nixpkgs.nixlore.dev>
In-Reply-To: <400924@nixpkgs.nixlore.dev>
References: <400924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400924/commits/0c0a3ab35cf0927f187658fc6bd19bfb91043f39
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 8706e9c984d9..b68ec66e6f22 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1813,6 +1813,15 @@ let
       '';
     });
 
+    trigger = old.trigger.overrideAttrs (attrs: {
+      postPatch = ''
+        # https://developer.r-project.org/blosxom.cgi/R-devel/NEWS/2025/01/08#n2025-01-08
+        substituteInPlace "src/trigger.c" \
+        --replace-fail "Calloc" "R_Calloc" \
+        --replace-fail "Free" "R_Free"
+      '';
+    });
+
     lwgeom = old.lwgeom.overrideAttrs (attrs: {
       configureFlags = [
         "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
