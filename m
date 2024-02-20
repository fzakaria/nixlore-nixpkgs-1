From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] [HACK] cmake/setup-hook: fail if we fixed anything
Date: Tue, 20 Feb 2024 10:08:15 +0000
Message-ID: <290170.patch.65223f6dac4d@nixpkgs.nixlore.dev>
In-Reply-To: <290170@nixpkgs.nixlore.dev>
References: <290170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290170/commits/65223f6dac4d9499232dc6ea631e98a116eed7fd
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/setup-hook.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index b28ed42b6896..4c61e9e9a406 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -8,6 +8,12 @@ fixCmakeFiles() {
     find "$1" \( -type f -name "*.cmake" -o -name "*.cmake.in" -o -name CMakeLists.txt \) -print |
         while read fn; do
             sed -e 's^/usr\([ /]\|$\)^/var/empty\1^g' -e 's^/opt\([ /]\|$\)^/var/empty\1^g' < "$fn" > "$fn.tmp"
+            if ! diff -u "$fn.tmp" "$fn"; then
+                echo "fixCmakeFiles actually fixed something"
+                if [ -z "${dontFailFixCmake-}" ]; then
+                    exit 123
+                fi
+            fi
             mv "$fn.tmp" "$fn"
         done
 }
