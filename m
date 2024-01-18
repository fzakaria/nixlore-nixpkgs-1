From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-engines.mozc: fix build issue
Date: Thu, 18 Jan 2024 03:08:03 +0000
Message-ID: <281674.patch.9cd9e5fdcaa9@nixpkgs.nixlore.dev>
In-Reply-To: <281674@nixpkgs.nixlore.dev>
References: <281674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281674/commits/9cd9e5fdcaa988e0fc00df7a575751056bdc6468
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../inputmethods/ibus-engines/ibus-mozc/default.nix   | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix
index 7333558aaaef..3ab4fd9d63c3 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix
@@ -20,8 +20,15 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ protobuf ibus gtk2 zinnia qt5.qtbase libxcb ];
 
-  postUnpack = lib.optionalString stdenv.isLinux ''
-    sed -i 's/-lc++/-lstdc++/g' $sourceRoot/src/gyp/common.gypi
+  postPatch = ''
+    substituteInPlace src/gyp/common.gypi \
+      --replace "'-stdlib=libc++'," "" \
+      --replace "-lc++" "-lstdc++"
+
+    pushd src/third_party/abseil-cpp/absl/strings/internal/str_format
+    cp extension.h extension.h_bak
+    cat <(echo "#include <stdint.h>") extension.h_bak > extension.h # prepend stdint
+    popd
   '';
 
   configurePhase = ''
