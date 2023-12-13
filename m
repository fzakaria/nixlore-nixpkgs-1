From: "Antoine Viallon" <antoine@lesviallon.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/setup.sh: use NIX_BUILD_CORES threads for xz decompression
Date: Wed, 13 Dec 2023 20:38:06 +0000
Message-ID: <274062.patch.d86c533dc475@nixpkgs.nixlore.dev>
In-Reply-To: <274062@nixpkgs.nixlore.dev>
References: <274062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274062/commits/d86c533dc47540d90fad7d1df8f2ac27349508a9
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 081024781eef..c29e23a2ab75 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1044,7 +1044,7 @@ _defaultUnpack() {
         case "$fn" in
             *.tar.xz | *.tar.lzma | *.txz)
                 # Don't rely on tar knowing about .xz.
-                xz -d < "$fn" | tar xf - --warning=no-timestamp
+                xz --threads=$NIX_BUILD_CORES -d < "$fn" | tar xf - --warning=no-timestamp
                 ;;
             *.tar | *.tar.* | *.tgz | *.tbz2 | *.tbz)
                 # GNU tar can automatically select the decompression method
