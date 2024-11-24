From: "Linus Vettiger" <linus4123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.posix-socket: fix build on darwin by linking the correct native dependencies
Date: Sun, 24 Nov 2024 16:18:54 +0000
Message-ID: <358753.patch.5d1dedb96f61@nixpkgs.nixlore.dev>
In-Reply-To: <358753@nixpkgs.nixlore.dev>
References: <358753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358753/commits/5d1dedb96f6123aa030534fa73512de99c0c058a
X-GitHub-Login: Linschlager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-darwin.nix        | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 71eacac9d63b..0fe47d98e910 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -175,6 +175,19 @@ self: super: ({
       configureFlags+=$(if [ -n "$frameworkPaths" ]; then echo -n "--ghc-options=-optl=$frameworkPaths"; fi)
     '' + (drv.preConfigure or "");
   }) super.OpenGLRaw;
+
+  posix-socket = overrideCabal (drv: {
+    # By default, the wrong uio.h is picked up which doesn't expose the UIO_MAXIOV constant.
+    # This links the correct internal file that contains this constant
+    # The upstream version contains code that doesn't compile but is hidden behind compiler
+    # directives that are always set on Linux but not on darwin. Removing the lines containing
+    # the invalid code actually makes it compile and work
+    postPatch = ''
+      substituteInPlace src/System/Posix/Socket.hsc --replace-fail '#include <sys/uio.h>' '#include "${pkgs.apple-sdk}/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/uio.h"'
+      sed -i 's|.*onException.*||g' src/System/Posix/Socket.hsc
+    '';
+  }) super.posix-socket;
+
   GLURaw = overrideCabal (drv: {
     librarySystemDepends = [];
     libraryHaskellDepends = drv.libraryHaskellDepends ++ [
