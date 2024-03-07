From: "Laszlo Gombos" <laszlo.gombos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dracut: 059 -> 060
Date: Thu, 07 Mar 2024 04:30:58 +0000
Message-ID: <293955.patch.2f43a0761047@nixpkgs.nixlore.dev>
In-Reply-To: <293955@nixpkgs.nixlore.dev>
References: <293955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293955/commits/2f43a076104712b3d987ae44e2d298f4802bcb3b
X-GitHub-Login: LaszloGombos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dracut/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
index e5461bddbc8f..d2bdd5a98768 100644
--- a/pkgs/os-specific/linux/dracut/default.nix
+++ b/pkgs/os-specific/linux/dracut/default.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation rec {
   pname = "dracut";
-  version = "059";
+  version = "060";
 
   src = fetchFromGitHub {
     owner = "dracutdevs";
     repo = "dracut";
-    rev = version;
-    hash = "sha256-zSyC2SnSQkmS/mDpBXG2DtVVanRRI9COKQJqYZZCPJM=";
+    rev = "856e7acdb1462803c2517c8d64afb2e34c73c735";
+    hash = "sha256-tjKH3xJNKtH+y23hxMXbvV6E3yXe7XctH31GC3Fg3KU=";
   };
 
   strictDeps = true;
@@ -57,8 +57,6 @@ stdenv.mkDerivation rec {
       --replace 'dracutbasedir="$dracutsysrootdir"/usr/lib/dracut' 'dracutbasedir="$dracutsysrootdir"'"$out/lib/dracut"
     substituteInPlace lsinitrd.sh \
       --replace 'dracutbasedir=/usr/lib/dracut' "dracutbasedir=$out/lib/dracut"
-
-    echo 'DRACUT_VERSION=${version}' >dracut-version.sh
   '';
 
   postFixup = ''
