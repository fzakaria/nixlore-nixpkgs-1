From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stdenv: Add move-libx32 hook for x32
Date: Tue, 15 Apr 2025 08:40:33 +0000
Message-ID: <398802.patch.de8d183aaa1c@nixpkgs.nixlore.dev>
In-Reply-To: <398802@nixpkgs.nixlore.dev>
References: <398802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398802/commits/de8d183aaa1c643ae4a0000f254f391054b3052b
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like lib64 for some 64-bit targets, some packages follow the convention
of installing libraries to libx32 on x32. Add move-libx32 analogous to
move-lib64.

Only enable it on x32 to avoid rebuilds.
---
 pkgs/build-support/setup-hooks/move-libx32.sh | 17 +++++++++++++++++
 pkgs/stdenv/generic/default.nix               |  3 +++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/move-libx32.sh

diff --git a/pkgs/build-support/setup-hooks/move-libx32.sh b/pkgs/build-support/setup-hooks/move-libx32.sh
new file mode 100644
index 000000000000..09a0c28d2fbe
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/move-libx32.sh
@@ -0,0 +1,17 @@
+# This setup hook is like _moveLib64 but it's for libx32
+
+fixupOutputHooks+=(_moveLibx32)
+
+_moveLibx32() {
+    if [ "${dontMoveLibx32-}" = 1 ]; then return; fi
+    if [ ! -e "$prefix/libx32" -o -L "$prefix/libx32" ]; then return; fi
+    echo "moving $prefix/libx32/* to $prefix/lib"
+    mkdir -p $prefix/lib
+    shopt -s dotglob
+    for i in $prefix/libx32/*; do
+        mv --no-clobber "$i" $prefix/lib
+    done
+    shopt -u dotglob
+    rmdir $prefix/libx32
+    ln -s lib $prefix/libx32
+}
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 4bb5be6021f7..4bd6661f6762 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -84,6 +84,9 @@ let
           ../../build-support/setup-hooks/set-source-date-epoch-to-latest.sh
           ../../build-support/setup-hooks/strip.sh
         ]
+        ++ lib.optionals hostPlatform.isX32 [
+          ../../build-support/setup-hooks/move-libx32.sh
+        ]
         ++ lib.optionals hasCC [ cc ];
 
       defaultBuildInputs = extraBuildInputs;
