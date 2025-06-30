From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/30] feat: Enable ch{own,mod} on chrome-sandbox
Date: Mon, 30 Jun 2025 15:14:46 +0000
Message-ID: <421273.patch.4f058ba12b46@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/4f058ba12b46fa440c9b47445a48fb6358c09b99
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia-ide/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index 376da3c646e1..35e346116605 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -203,9 +203,9 @@ stdenv.mkDerivation rec {
       $out/opt/$pname/theia-ide{,-electron-app} \
       ;
 
-    # # Fix chrome-sandbox permissions
-    # chown root "$out/opt/$pname/chrome-sandbox"
-    # chmod 4755 "$out/opt/$pname/chrome-sandbox"
+    # Fix chrome-sandbox permissions
+    chown --verbose root "$out/opt/$pname/chrome-sandbox"
+    chmod --verbose 4755 "$out/opt/$pname/chrome-sandbox"
 
     # Executable wrapper
     # makeWrapper '${electron}/bin/electron' "$out/bin/$pname" \
