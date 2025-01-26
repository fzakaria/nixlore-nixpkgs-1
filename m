From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] qt6.qtwebengine: add patch for unprefixed Darwin toolchain binaries
Date: Sun, 26 Jan 2025 23:52:35 +0000
Message-ID: <377168.patch.8189c0ab4db6@nixpkgs.nixlore.dev>
In-Reply-To: <377168@nixpkgs.nixlore.dev>
References: <377168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377168/commits/8189c0ab4db606509706576ae0123d2c03e510ff
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin-use-unprefixed-toolchain-binaries.patch   | 12 ++++++++++++
 .../libraries/qt-6/modules/qtwebengine/default.nix   |  3 +++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-use-unprefixed-toolchain-binaries.patch

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-use-unprefixed-toolchain-binaries.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-use-unprefixed-toolchain-binaries.patch
new file mode 100644
index 000000000000..a03ead3cd79a
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-use-unprefixed-toolchain-binaries.patch
@@ -0,0 +1,12 @@
+--- a/src/3rdparty/chromium/build/mac/find_sdk.py
++++ b/src/3rdparty/chromium/build/mac/find_sdk.py
+@@ -90,8 +90,7 @@
+     print(sdk_path)
+ 
+   if options.print_bin_path:
+-    bin_path = 'Toolchains/XcodeDefault.xctoolchain/usr/bin/'
+-    print(os.path.join(dev_dir, bin_path))
++    print()
+ 
+   if options.print_sdk_build:
+     system_version_plist = os.path.join(sdk_path,
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index d58cb993f912..32e8ec3acf69 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -112,6 +112,9 @@ qtModule {
     # Override locales install path so they go to QtWebEngine's $out
     ./locales-path.patch
 
+    # Don’t look for binaries in the Darwin developer directory.
+    ./darwin-use-unprefixed-toolchain-binaries.patch
+
     # Fix build of vendored xnnpack on aarch64/gcc14
     # FIXME: remove when upstream updates
     (fetchpatch {
