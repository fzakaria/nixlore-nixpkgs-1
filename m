From: "Abhishek Singh" <abhisheksingh0x558@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zrok: support darwin platforms
Date: Sat, 21 Jun 2025 10:42:25 +0000
Message-ID: <418700.patch.502912d85873@nixpkgs.nixlore.dev>
In-Reply-To: <418700@nixpkgs.nixlore.dev>
References: <418700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418700/commits/502912d85873955f985348c415ea3fb84851b111
X-GitHub-Login: abhisheksingh0x558
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zr/zrok/package.nix | 6 ++++++
 pkgs/by-name/zr/zrok/update.sh   | 4 ++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/by-name/zr/zrok/package.nix b/pkgs/by-name/zr/zrok/package.nix
index 5e8c89cc9309..5319e53de7f7 100644
--- a/pkgs/by-name/zr/zrok/package.nix
+++ b/pkgs/by-name/zr/zrok/package.nix
@@ -13,6 +13,8 @@ let
       x86_64-linux = "linux_amd64";
       aarch64-linux = "linux_arm64";
       armv7l-linux = "linux_armv7";
+      x86_64-darwin = "darwin_amd64";
+      aarch64-darwin = "darwin_arm64";
     }
     .${system} or throwSystem;
 
@@ -21,6 +23,8 @@ let
       x86_64-linux = "sha256-Ewez2QUsIAmxyjxR8wvt7UJpXVHjIb8s6gGF1YNgrec=";
       aarch64-linux = "sha256-5hZaOqnTYWeUJXGObzUZMqE62ZgNvJ9Wi8shVng10l8=";
       armv7l-linux = "sha256-MOM0OS2/mhYaxowsBVnZH0poR+wXsbjsJKldU/nAfjU=";
+      x86_64-darwin = "sha256-DlB24u4CPK5NqrX+vlDJWqjtcz04X0UQurYY0hZtZ0Q=";
+      aarch64-darwin = "sha256-HS7xMpJUFm2PYEe4aXMJ5THGklDTAuziCtcCgf7sX9Q=";
     }
     .${system} or throwSystem;
 in
@@ -61,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
       "aarch64-linux"
       "armv7l-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
diff --git a/pkgs/by-name/zr/zrok/update.sh b/pkgs/by-name/zr/zrok/update.sh
index 71a09919a850..51cfa0fc4550 100755
--- a/pkgs/by-name/zr/zrok/update.sh
+++ b/pkgs/by-name/zr/zrok/update.sh
@@ -30,9 +30,13 @@ ZROK_VER=$(curl -Ls -w "%{url_effective}" -o /dev/null https://github.com/openzi
 ZROK_LINUX_X64_SHA256=$(fetch_arch "$ZROK_VER" "linux_amd64")
 ZROK_LINUX_AARCH64_SHA256=$(fetch_arch "$ZROK_VER" "linux_arm64")
 ZROK_LINUX_ARMV7L_SHA256=$(fetch_arch "$ZROK_VER" "linux_armv7")
+ZROK_DARWIN_X64_SHA256=$(fetch_arch "$ZROK_VER" "darwin_amd64")
+ZROK_DARWIN_AARCH64_SHA256=$(fetch_arch "$ZROK_VER" "darwin_arm64")
 
 sed -i "s/version = \".*\"/version = \"$ZROK_VER\"/" "$NIX_DRV"
 
 replace_sha "x86_64-linux" "$ZROK_LINUX_X64_SHA256"
 replace_sha "aarch64-linux" "$ZROK_LINUX_AARCH64_SHA256"
 replace_sha "armv7l-linux" "$ZROK_LINUX_ARMV7L_SHA256"
+replace_sha "x86_64-darwin" "$ZROK_DARWIN_X64_SHA256"
+replace_sha "aarch64-darwin" "$ZROK_DARWIN_AARCH64_SHA256"
