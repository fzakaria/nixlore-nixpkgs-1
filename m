From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/72] Update pkgs/stdenv/freebsd/autotools-abspath.sh: make enumeration cleaner
Date: Sun, 17 Mar 2024 07:48:05 +0000
Message-ID: <296581.patch.306fb57dd64c@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/306fb57dd64cfa556a4f9731e3a0555e74405705
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/stdenv/freebsd/autotools-abspath.sh | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/stdenv/freebsd/autotools-abspath.sh b/pkgs/stdenv/freebsd/autotools-abspath.sh
index fa1807e97906..5607b507bd58 100644
--- a/pkgs/stdenv/freebsd/autotools-abspath.sh
+++ b/pkgs/stdenv/freebsd/autotools-abspath.sh
@@ -2,10 +2,7 @@ postPatchHooks+=(autotoolsAbspathHook)
 
 autotoolsAbspathHook() {
     if [ -z "$dontAutopatchAutotools" ]; then
-        AUTOTOOLS_FILES="configure config.guess"
-        for filename in $AUTOTOOLS_FILES; do
-            find . -name $filename -exec \
-                sed -e 's@/usr/bin/uname@uname@g' -i '{}' ';'
-        done
+        find . \( -name 'configure' -o -name 'config.guess' \) -type f -exec \
+            sed -e 's@/usr/bin/uname@uname@g' -i '{}' ';'
     fi
 }
