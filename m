From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] keeweb: fix gtk wrapping
Date: Fri, 30 Aug 2024 20:42:01 +0000
Message-ID: <338469.patch.9c81cde9e564@nixpkgs.nixlore.dev>
In-Reply-To: <338469@nixpkgs.nixlore.dev>
References: <338469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338469/commits/9c81cde9e5646b9e96f756794c7bacc5e1f17019
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keeweb/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keeweb/package.nix b/pkgs/by-name/ke/keeweb/package.nix
index b4242b080800..c24f859a3c17 100644
--- a/pkgs/by-name/ke/keeweb/package.nix
+++ b/pkgs/by-name/ke/keeweb/package.nix
@@ -121,11 +121,14 @@ else
       mkdir -p $out/bin
       cp -r usr/share $out/share
 
+      runHook postInstall
+    '';
+
+    postFixup = ''
       makeWrapper $out/share/keeweb-desktop/keeweb $out/bin/keeweb \
         --argv0 "keeweb" \
         --add-flags "$out/share/keeweb-desktop/resources/app.asar" \
-        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath libraries}"
-
-      runHook postInstall
+        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath libraries}" \
+        ''${gappsWrapperArgs[@]}
     '';
   }
