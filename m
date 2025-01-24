From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] positron-bin: added support for aarch64-linux
Date: Fri, 24 Jan 2025 16:26:28 +0000
Message-ID: <376434.patch.822e404d2782@nixpkgs.nixlore.dev>
In-Reply-To: <376434@nixpkgs.nixlore.dev>
References: <376434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376434/commits/822e404d2782625097213d8c4f586598f4a79c5d
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/positron-bin/package.nix | 34 ++++++++++++++++++++----
 pkgs/by-name/po/positron-bin/update.sh   | 19 ++++++++++---
 2 files changed, 44 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
index ab2d5233fdf9..587de5f1f910 100644
--- a/pkgs/by-name/po/positron-bin/package.nix
+++ b/pkgs/by-name/po/positron-bin/package.nix
@@ -32,11 +32,21 @@ stdenv.mkDerivation {
         url = "https://github.com/posit-dev/positron/releases/download/${version}/Positron-${version}.dmg";
         hash = "sha256-eqThNxOLxxoysOaYQPwGFFG7tCESBDERxbYzwBoIbxI=";
       }
+    else if stdenv.hostPlatform.isLinux then
+      if stdenv.hostPlatform.system == "x86_64-linux" then
+        fetchurl {
+          url = "https://github.com/posit-dev/positron/releases/download/${version}/Positron-${version}-x64.deb";
+          hash = "sha256-XJ5otDdqMGKitCl6oSECT8al6ZE/MEBrt/EE2wS/Ayg=";
+        }
+      else if stdenv.hostPlatform.system == "aarch64-linux" then
+        fetchurl {
+          url = "https://github.com/posit-dev/positron/releases/download/${version}/Positron-${version}-arm64.deb";
+          hash = "sha256-JCNu87XJjNYaYmRwdjkZfsp0uAmHscGNocI48sPoXjU";
+        }
+      else
+        throw "Unsupported Linux platform: ${stdenv.hostPlatform.system}"
     else
-      fetchurl {
-        url = "https://github.com/posit-dev/positron/releases/download/${version}/Positron-${version}-x64.deb";
-        hash = "sha256-XJ5otDdqMGKitCl6oSECT8al6ZE/MEBrt/EE2wS/Ayg=";
-      };
+      throw "Unsupported platform: ${stdenv.hostPlatform.system}";
 
   buildInputs =
     [ makeShellWrapper ]
@@ -74,6 +84,17 @@ stdenv.mkDerivation {
     (lib.getLib systemd)
   ];
 
+  unpackPhase =
+    if stdenv.hostPlatform.isLinux then
+      ''
+        runHook preUnpack
+        # The deb file contains a setuid binary, so 'dpkg -x' doesn't work here
+        dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner
+        runHook postUnpack
+      ''
+    else
+      "";
+
   installPhase =
     if stdenv.hostPlatform.isDarwin then
       ''
@@ -128,6 +149,9 @@ stdenv.mkDerivation {
       detroyejr
     ];
     mainProgram = "positron";
-    platforms = [ "x86_64-linux" ] ++ platforms.darwin;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ] ++ platforms.darwin;
   };
 }
diff --git a/pkgs/by-name/po/positron-bin/update.sh b/pkgs/by-name/po/positron-bin/update.sh
index b9fbf02ff684..98a27dd70a4e 100755
--- a/pkgs/by-name/po/positron-bin/update.sh
+++ b/pkgs/by-name/po/positron-bin/update.sh
@@ -27,16 +27,27 @@ new_hash=$(nix store prefetch-file --json --hash-type sha256 \
 
 sed -i "s|$current_hash|$new_hash|g" $positron_nix
 
-# Update Linux hash.
-current_hash=$(nix store prefetch-file --json --hash-type sha256 \
+# Update Linux hash for x64.
+current_hash_x64=$(nix store prefetch-file --json --hash-type sha256 \
     "https://github.com/posit-dev/positron/releases/download/${current_version}/Positron-${current_version}.deb" \
     | jq -r .hash)
 
-new_hash=$(nix store prefetch-file --json --hash-type sha256 \
+new_hash_x64=$(nix store prefetch-file --json --hash-type sha256 \
     "https://github.com/posit-dev/positron/releases/download/${new_version}/Positron-${new_version}-x64.deb" \
     | jq -r .hash)
 
-sed -i "s|$current_hash|$new_hash|g" $positron_nix
+sed -i "s|$current_hash_x64|$new_hash_x64|g" $positron_nix
+
+# Update Linux hash for arm64.
+current_hash_arm64=$(nix store prefetch-file --json --hash-type sha256 \
+    "https://github.com/posit-dev/positron/releases/download/${current_version}/Positron-${current_version}.deb" \
+    | jq -r .hash)
+
+new_hash_arm64=$(nix store prefetch-file --json --hash-type sha256 \
+    "https://github.com/posit-dev/positron/releases/download/${new_version}/Positron-${new_version}-arm64.deb" \
+    | jq -r .hash)
+
+sed -i "s|$current_hash_arm64|$new_hash_arm64|g" $positron_nix
 
 # Update version
 sed -i "s|$current_version|$new_version|g" $positron_nix
