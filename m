From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/30] refac: Use full option for readability (install)
Date: Mon, 30 Jun 2025 15:14:43 +0000
Message-ID: <421273.patch.43659bff3567@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/43659bff3567c8d6fc184b5fd0cebd037b1c3fc1
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia-ide/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index 82833daab86e..a651e0d973cc 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -173,7 +173,11 @@ stdenv.mkDerivation rec {
     mkdir --parents "$out/lib/$pname"
     cp --recursive ./* "$out/lib/$pname"
 
-    install -Dm444 ./resources/app/resources/icons/WindowIcon/512-512.png "$out/share/pixmaps/$pname.png"
+    install --verbose -D --mode 444 \
+      ./resources/app/resources/icons/WindowIcon/512-512.png \
+      "$out/share/pixmaps/$pname.png" \
+      ;
+
     popd
 
     # Executable wrapper
