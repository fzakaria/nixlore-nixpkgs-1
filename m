From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/40] darwin."10.13.6".xnu: Drop outdated substitutes
Date: Fri, 08 Dec 2023 22:33:39 +0000
Message-ID: <273017.patch.6454d19ac289@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/6454d19ac289f96970b4db6405ebd01afe3cf1fe
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/xnu/10.13.6.nix            | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
index fceb3d6ba6cd..28594f2b18d2 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
@@ -21,8 +21,7 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
 
     substituteInPlace makedefs/MakeInc.cmd \
       --replace "/usr/bin/" "" \
-      --replace "/bin/" "" \
-      --replace "-Werror " ""
+      --replace "/bin/" ""
 
     substituteInPlace makedefs/MakeInc.def \
       --replace "-c -S -m" "-c -m"
@@ -38,14 +37,11 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
 
     substituteInPlace libsyscall/xcodescripts/mach_install_mig.sh \
       --replace "/usr/include" "/include" \
-      --replace "/usr/local/include" "/include" \
       --replace 'MIG=`' "# " \
       --replace 'MIGCC=`' "# " \
-      --replace " -o 0" "" \
       --replace '$SRC/$mig' '-I$DSTROOT/include $SRC/$mig' \
       --replace '$SRC/servers/netname.defs' '-I$DSTROOT/include $SRC/servers/netname.defs' \
       --replace '$BUILT_PRODUCTS_DIR/mig_hdr' '$BUILT_PRODUCTS_DIR' \
-      --replace 'MACHINE_ARCH=armv7' 'MACHINE_ARCH=arm64' # this might break the comments saying 32-bit is required
 
     patchShebangs .
   '' + lib.optionalString stdenv.isAarch64 ''
