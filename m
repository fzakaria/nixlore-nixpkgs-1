From: "Eduard-Mihai Burtescu" <eddyb@lyken.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv/ndk-bundle: fix auto-patching and mandate its success.
Date: Thu, 04 Jan 2024 07:55:46 +0000
Message-ID: <278658.patch.e4de24f4ddbc@nixpkgs.nixlore.dev>
In-Reply-To: <278658@nixpkgs.nixlore.dev>
References: <278658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278658/commits/e4de24f4ddbc8a173c8fc9f009364da51570348b
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mobile/androidenv/ndk-bundle/default.nix  | 33 ++++++++++++++-----
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
index a9e1aaca5508..dfaa79d5a489 100644
--- a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
+++ b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
@@ -11,22 +11,37 @@ deployAndroidPackage rec {
   inherit package os;
   nativeBuildInputs = [ makeWrapper ]
     ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
-  autoPatchelfIgnoreMissingDeps = true;
-  buildInputs = lib.optionals (os == "linux") [ pkgs.zlib ];
+  buildInputs = lib.optionals (os == "linux") [
+    pkgs.stdenv.cc.cc.lib
+    pkgs.zlib
+
+    # Python module dependencies.
+    pkgs.bzip2
+    pkgs.libxcrypt-legacy
+    pkgs.ncurses5
+  ];
 
   patchElfBnaries = ''
+
     # Patch the executables of the toolchains, but not the libraries -- they are needed for crosscompiling
-    if [ -d $out/libexec/android-sdk/ndk-bundle/toolchains/renderscript/prebuilt/linux-x86_64/lib64 ]; then
-      addAutoPatchelfSearchPath $out/libexec/android-sdk/ndk-bundle/toolchains/renderscript/prebuilt/linux-x86_64/lib64
+    if [ -d $out/libexec/android-sdk/ndk-bundle/toolchains/renderscript/prebuilt/linux-x86_64/lib ]; then
+      addAutoPatchelfSearchPath $out/libexec/android-sdk/ndk-bundle/toolchains/renderscript/prebuilt/linux-x86_64/lib
     fi
 
-    if [ -d $out/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/lib64 ]; then
-      addAutoPatchelfSearchPath $out/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/lib64
+    if [ -d $out/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/lib ]; then
+      addAutoPatchelfSearchPath $out/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/lib
     fi
 
-    find toolchains -type d -name bin -or -name lib64 | while read dir; do
-      autoPatchelf "$dir"
-    done
+    if [ -d $out/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/python3/lib ]; then
+      addAutoPatchelfSearchPath $out/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/python3/lib
+    fi
+
+    # find toolchains -type d -name bin -or -name lib | while read dir; do
+    #   autoPatchelf "$dir"
+    # done
+    if [ -d toolchains/llvm/prebuilt/linux-x86_64 ]; then
+      autoPatchelf toolchains/llvm/prebuilt/linux-x86_64
+    fi
 
     # Patch executables
     if [ -d prebuilt/linux-x86_64 ]; then
