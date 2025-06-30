From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/30] refac: Use full options for readability
Date: Mon, 30 Jun 2025 15:14:42 +0000
Message-ID: <421273.patch.2812868b0b6f@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/2812868b0b6fd40189598d494cc65250dc1ae8c9
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia-ide/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index 609c7858736b..82833daab86e 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -169,8 +169,9 @@ stdenv.mkDerivation rec {
 
     # Package directory
     pushd ./applications/electron/dist/linux-unpacked
-    mkdir -p "$out/lib/$pname"
-    cp -r ./* "$out/lib/$pname"
+
+    mkdir --parents "$out/lib/$pname"
+    cp --recursive ./* "$out/lib/$pname"
 
     install -Dm444 ./resources/app/resources/icons/WindowIcon/512-512.png "$out/share/pixmaps/$pname.png"
     popd
