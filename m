From: "ElnuDev" <elnu@elnu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pureref: 1.11.1 -> 2.0.2
Date: Wed, 28 Aug 2024 22:14:01 +0000
Message-ID: <338039.patch.b7e2b0058a41@nixpkgs.nixlore.dev>
In-Reply-To: <338039@nixpkgs.nixlore.dev>
References: <338039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338039/commits/b7e2b0058a416b1c6bbc6953535fa46ac5cb442a
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/pureref/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/pureref/default.nix b/pkgs/applications/graphics/pureref/default.nix
index 552f56a6b5c4..2e355ee37614 100644
--- a/pkgs/applications/graphics/pureref/default.nix
+++ b/pkgs/applications/graphics/pureref/default.nix
@@ -2,14 +2,14 @@
 
 appimageTools.wrapType1 rec {
   pname = "pureref";
-  version = "1.11.1";
+  version = "2.0.2";
 
   src = runCommand "PureRef-${version}_x64.Appimage" {
     nativeBuildInputs = [ curl gnugrep cacert ];
-    outputHash = "sha256-da/dH0ruI562JylpvE9f2zMUSJ56+T7Y0xlP/xr3yhY=";
+    outputHash = "sha256-dCiQlYtjIkh/3x3Rt3Yzbn1KN7ip37Rxv1u8D9y+EMA=";
   } ''
     key="$(curl "https://www.pureref.com/download.php" --silent | grep '%3D%3D' | cut -d '"' -f2)"
-    curl "https://www.pureref.com/files/build.php?build=LINUX64.Appimage&version=${version}&downloadKey=$key" --output $out
+    curl -L "https://www.pureref.com/files/build.php?build=LINUX64.Appimage&version=${version}&downloadKey=$key" --output $out
   '';
 
   meta = with lib; {
