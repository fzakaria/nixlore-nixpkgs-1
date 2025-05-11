From: "Anderson Torres" <anderson.torres.8519@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: use more robust directory detection in Bash scripts
Date: Sun, 11 May 2025 17:30:56 +0000
Message-ID: <406231.patch.c5ffab8a5d7a@nixpkgs.nixlore.dev>
In-Reply-To: <406231@nixpkgs.nixlore.dev>
References: <406231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406231/commits/c5ffab8a5d7a0a1e688a1342ccb4faf327257032
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/update-patch-set.sh | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/shells/bash/update-patch-set.sh b/pkgs/shells/bash/update-patch-set.sh
index ee785cc83123..6e9b808f82ab 100755
--- a/pkgs/shells/bash/update-patch-set.sh
+++ b/pkgs/shells/bash/update-patch-set.sh
@@ -14,9 +14,9 @@ fi
 
 PROJECT="$1"
 VERSION="$2"
-DIR=$(dirname "$0")
+SCRIPT_DIRECTORY=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
 VERSION_CONDENSED="$(echo "$VERSION" | sed -es/\\.//g)"
-PATCH_LIST="$DIR/$PROJECT-$VERSION-patches.nix"
+PATCH_LIST="${SCRIPT_DIRECTORY}/$PROJECT-$VERSION-patches.nix"
 
 set -e
 
@@ -35,14 +35,14 @@ rm gpgkey.asc{,.md5}
 
 for i in {001..100}
 do
-    wget -P "$DIR" "ftp.gnu.org/gnu/$PROJECT/$PROJECT-$VERSION-patches/$PROJECT$VERSION_CONDENSED-$i" || break
-    wget -P "$DIR" "ftp.gnu.org/gnu/$PROJECT/$PROJECT-$VERSION-patches/$PROJECT$VERSION_CONDENSED-$i.sig"
-    gpg --verify "$DIR/$PROJECT$VERSION_CONDENSED-$i.sig"
-    hash=$(nix-hash --flat --type sha256 --base32 "$DIR/$PROJECT$VERSION_CONDENSED-$i")
+    wget -P "${SCRIPT_DIRECTORY}" "ftp.gnu.org/gnu/$PROJECT/$PROJECT-$VERSION-patches/$PROJECT$VERSION_CONDENSED-$i" || break
+    wget -P "${SCRIPT_DIRECTORY}" "ftp.gnu.org/gnu/$PROJECT/$PROJECT-$VERSION-patches/$PROJECT$VERSION_CONDENSED-$i.sig"
+    gpg --verify "${SCRIPT_DIRECTORY}/$PROJECT$VERSION_CONDENSED-$i.sig"
+    hash=$(nix-hash --flat --type sha256 --base32 "${SCRIPT_DIRECTORY}/$PROJECT$VERSION_CONDENSED-$i")
     echo "(patch \"$i\" \"$hash\")"	\
     >> "$PATCH_LIST"
 
-    rm -f "$DIR/$PROJECT$VERSION_CONDENSED-$i"{,.sig}
+    rm -f "${SCRIPT_DIRECTORY}/$PROJECT$VERSION_CONDENSED-$i"{,.sig}
 done
 
 echo "]" >> "$PATCH_LIST"
