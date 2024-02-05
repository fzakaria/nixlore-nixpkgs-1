From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libpng: simplify working around xz unpack issue
Date: Mon, 05 Feb 2024 22:38:13 +0000
Message-ID: <286579.patch.59bd6547c835@nixpkgs.nixlore.dev>
In-Reply-To: <286579@nixpkgs.nixlore.dev>
References: <286579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286579/commits/59bd6547c835042baabc26cf7bcaa7d07bc187f4
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libpng/setup-xz-workaround.sh | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libpng/setup-xz-workaround.sh b/pkgs/development/libraries/libpng/setup-xz-workaround.sh
index e1262a26d5f0..44942e1b8c04 100644
--- a/pkgs/development/libraries/libpng/setup-xz-workaround.sh
+++ b/pkgs/development/libraries/libpng/setup-xz-workaround.sh
@@ -1048,11 +1048,7 @@ _defaultUnpack() {
                 # stages. The XZ_OPT env var is only used by the full "XZ utils" implementation, which supports
                 # the --threads (-T) flag. This allows us to enable multithreaded decompression exclusively on
                 # that implementation, without the use of complex bash conditionals and checks.
-                DECOMPRESSED=$(mktemp xz.decompressed.XXXXXX)
-                XZ_OPT="--threads=$NIX_BUILD_CORES" xz -d < "$fn" > $DECOMPRESSED
-                tar xf - --warning=no-timestamp < $DECOMPRESSED
-                rm -f $DECOMPRESSED
-                # XZ_OPT="--threads=$NIX_BUILD_CORES" xz -d < "$fn" | tar xf - --warning=no-timestamp
+                (XZ_OPT="--threads=$NIX_BUILD_CORES" xz -d < "$fn"; true) | tar xf - --warning=no-timestamp
                 ;;
             *.tar | *.tar.* | *.tgz | *.tbz2 | *.tbz)
                 # GNU tar can automatically select the decompression method
