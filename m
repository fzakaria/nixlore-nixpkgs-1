From: "Theo Paris" <theo@tinted.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsc: init at unstable-2026-02-19
Date: Tue, 14 Jan 2025 01:27:19 +0000
Message-ID: <373600.patch.ce497af4103e@nixpkgs.nixlore.dev>
In-Reply-To: <373600@nixpkgs.nixlore.dev>
References: <373600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373600/commits/ce497af4103e753a2c1e110d6f57ea36defdd981
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Theo Paris <theo@theoparis.com>
Change-Id: I5a9cc7ace01de8b9e31381edbdb610a36a6a6964
---
 pkgs/by-name/js/jsc/package.nix | 91 +++++++++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/js/jsc/package.nix

diff --git a/pkgs/by-name/js/jsc/package.nix b/pkgs/by-name/js/jsc/package.nix
new file mode 100644
index 000000000000..d598a393f1de
--- /dev/null
+++ b/pkgs/by-name/js/jsc/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  clangStdenv,
+  autoPatchelfHook,
+  fetchgit,
+  cmakeMinimal,
+  ninja,
+  icu,
+  perl,
+  ruby,
+  python3,
+  rsync,
+  enableStatic ? clangStdenv.hostPlatform.isStatic,
+}:
+
+clangStdenv.mkDerivation {
+  pname = "javascriptcore";
+  version = "unstable-2026-02-19";
+
+  src = fetchgit {
+    url = "https://github.com/WebKit/WebKit";
+    rev = "e2639ef69577f28d66dc711233148970ba221657";
+    hash = "sha256-J54SZ2uKWaXPJp2A8RATGzg2FgqDlZ0zoM8mmaxXY+c=";
+    deepClone = false;
+    fetchSubmodules = false;
+  };
+
+  nativeBuildInputs = [
+    cmakeMinimal
+    ninja
+    perl
+    ruby
+    python3
+    rsync
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    icu
+  ];
+
+  cmakeFlags = [
+    "-GNinja"
+    "-DPORT=JSCOnly"
+    "-DENABLE_C_LOOP=OFF"
+    "-DUSE_SYSTEM_MALLOC=ON"
+    "-DENABLE_C_LOOP=OFF"
+    "-DDEVELOPER_MODE=ON"
+    "-DENABLE_API_TESTS=ON"
+    "-DCMAKE_SKIP_BUILD_RPATH=ON"
+    (lib.cmakeBool "ENABLE_STATIC_JSC" enableStatic)
+  ];
+
+  # WebKit doesn't have a CMake install target
+  installPhase = ''
+    mkdir -p $out/{bin,lib,include}
+
+    # 1. Copy all headers from Source/JavaScriptCore while preserving directory structure
+    # This will create $out/include/Source/JavaScriptCore/...
+    find ../Source/JavaScriptCore -name "*.h" -exec cp --parents {} $out/include/ \;
+
+    # 2. Move them to the standard include path and clean up the extra nesting
+    mv $out/include/../Source/JavaScriptCore $out/include/JavaScriptCore
+    rm -rf $out/include/../Source
+
+    # 3. Copy WTF and bmalloc (straightforward paths)
+    cp -r ../Source/WTF/wtf $out/include/
+    mkdir -p $out/include/bmalloc
+    cp -r ../Source/bmalloc/bmalloc/*.h $out/include/bmalloc/
+
+    # 4. Copy Generated/Derived headers (InternalPromise, etc. live here)
+    # These are usually in the build directory, not the source directory
+    cp -r JavaScriptCore/DerivedSources/*.h $out/include/JavaScriptCore/ 2>/dev/null || true
+
+    # 5. Binaries and Libraries
+    cp bin/jsc $out/bin/
+    cp lib/libJavaScriptCore* $out/lib/
+  '';
+
+  meta = {
+    description = "The built-in JavaScript engine for WebKit, which implements ECMAScript as in ECMA-262 specification.";
+    homepage = "https://docs.webkit.org/Deep%20Dive/JSC/JavaScriptCore.html";
+    license = [
+      lib.licenses.lgpl2Plus
+      lib.licenses.bsd2
+    ];
+    maintainers = [ lib.maintainers.theoparis ];
+    platforms = lib.platforms.all;
+    mainProgram = "jsc";
+  };
+}
