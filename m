From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nodejs: move libv8 hack to separate file
Date: Wed, 14 Aug 2024 16:40:59 +0000
Message-ID: <334662.patch.9f766209ff21@nixpkgs.nixlore.dev>
In-Reply-To: <334662@nixpkgs.nixlore.dev>
References: <334662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334662/commits/9f766209ff21869f9481c334dfb33eb2382448d2
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/default.nix | 30 +++++--------------------
 pkgs/development/web/nodejs/libv8.sh    | 23 +++++++++++++++++++
 2 files changed, 29 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/web/nodejs/libv8.sh

diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
index 227075f81609..c82304d66b6f 100644
--- a/pkgs/development/web/nodejs/default.nix
+++ b/pkgs/development/web/nodejs/default.nix
@@ -353,30 +353,12 @@ let
             done
           done
         ''
-        + ''
-          # assemble a static v8 library and put it in the 'libv8' output
-          mkdir -p $libv8/lib
-          pushd out/Release/obj
-          find . -path "./torque_*/**/*.o" -or -path "./v8*/**/*.o" | sort -u >files
-          $AR -cqs $libv8/lib/libv8.a @files
-          popd
-
-          # copy v8 headers
-          cp -r deps/v8/include $libv8/
-
-          # create a pkgconfig file for v8
-          major=$(grep V8_MAJOR_VERSION deps/v8/include/v8-version.h | cut -d ' ' -f 3)
-          minor=$(grep V8_MINOR_VERSION deps/v8/include/v8-version.h | cut -d ' ' -f 3)
-          patch=$(grep V8_PATCH_LEVEL deps/v8/include/v8-version.h | cut -d ' ' -f 3)
-          mkdir -p $libv8/lib/pkgconfig
-          cat >$libv8/lib/pkgconfig/v8.pc <<EOF
-          Name: v8
-          Description: V8 JavaScript Engine
-          Version: $major.$minor.$patch
-          Libs: -L$libv8/lib -lv8 -pthread -licui18n -licuuc
-          Cflags: -I$libv8/include
-          EOF
-        '';
+        # Some packages currently use Node.js as v8 library provider because the
+        # actual v8 package is extremely outdated. This is wrong and we should
+        # instead update v8 package in Nixpkgs.
+        # TODO: remove after v8 package is up-to-date and there are no users of
+        # libv8 output in Nixpkgs.
+        + builtins.readFile ./libv8.sh;
 
       passthru.tests = {
         version = testers.testVersion {
diff --git a/pkgs/development/web/nodejs/libv8.sh b/pkgs/development/web/nodejs/libv8.sh
new file mode 100644
index 000000000000..8d6a17917bed
--- /dev/null
+++ b/pkgs/development/web/nodejs/libv8.sh
@@ -0,0 +1,23 @@
+# A hack to assemble a static v8 library and put it in the 'libv8' output.
+
+mkdir -p "$libv8"/lib
+pushd out/Release/obj
+find . -path "./torque_*/**/*.o" -or -path "./v8*/**/*.o" | sort -u >files
+$AR -cqs $libv8/lib/libv8.a @files
+popd
+
+# copy v8 headers
+cp -r deps/v8/include $libv8/
+
+# create a pkgconfig file for v8
+major=$(grep V8_MAJOR_VERSION deps/v8/include/v8-version.h | cut -d ' ' -f 3)
+minor=$(grep V8_MINOR_VERSION deps/v8/include/v8-version.h | cut -d ' ' -f 3)
+patch=$(grep V8_PATCH_LEVEL deps/v8/include/v8-version.h | cut -d ' ' -f 3)
+mkdir -p $libv8/lib/pkgconfig
+cat >$libv8/lib/pkgconfig/v8.pc <<EOF
+Name: v8
+Description: V8 JavaScript Engine
+Version: $major.$minor.$patch
+Libs: -L$libv8/lib -lv8 -pthread -licui18n -licuuc
+Cflags: -I$libv8/include
+EOF
