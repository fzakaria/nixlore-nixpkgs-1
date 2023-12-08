From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] darwin."10.13.6".xnu: Drop redundant substitutes
Date: Fri, 08 Dec 2023 22:31:24 +0000
Message-ID: <273016.patch.1f7fee580fb3@nixpkgs.nixlore.dev>
In-Reply-To: <273016@nixpkgs.nixlore.dev>
References: <273016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273016/commits/1f7fee580fb34719c798a1ff38099c346ee52750
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: paparodeo <170618376+paparodeo@users.noreply.github.com>
---
 .../darwin/apple-source-releases/xnu/10.13.6.nix            | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
index d34532118933..ab3b5739423a 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
@@ -32,12 +32,6 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
     substituteInPlace makedefs/MakeInc.top \
       --replace-fail "MEMORY_SIZE := " 'MEMORY_SIZE := 1073741824 # '
 
-    substituteInPlace libkern/kxld/Makefile \
-      --replace-fail "-Werror " ""
-
-    substituteInPlace SETUP/kextsymboltool/Makefile \
-      --replace-fail "-lstdc++" "-lc++ -lc++abi"
-
     substituteInPlace libsyscall/xcodescripts/mach_install_mig.sh \
       --replace-fail "/usr/include" "/include" \
       --replace-fail 'MIG=`' "# " \
