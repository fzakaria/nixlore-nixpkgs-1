From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] debugserver: init at 1.11.1
Date: Sat, 18 Jan 2025 16:44:20 +0000
Message-ID: <374846.patch.4d88be42bd08@nixpkgs.nixlore.dev>
In-Reply-To: <374846@nixpkgs.nixlore.dev>
References: <374846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374846/commits/4d88be42bd0831530e1d9f887f1d8bb633dce20e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debugserver/package.nix       | 51 +++++++++++++++++++
 .../compilers/llvm/common/lldb.nix            |  1 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/de/debugserver/package.nix

diff --git a/pkgs/by-name/de/debugserver/package.nix b/pkgs/by-name/de/debugserver/package.nix
new file mode 100644
index 000000000000..ac34ffdafc83
--- /dev/null
+++ b/pkgs/by-name/de/debugserver/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchurl,
+  stdenvNoCC,
+  unzip,
+}:
+
+let
+  platforms = {
+    aarch64-darwin = {
+      arch = "arm64";
+      hash = "sha256-M4VYOmd72I8GAkRbeBztqbugrb4eHSotTUyrkmPmreA=";
+    };
+    x86_64-darwin = {
+      arch = "x64";
+      hash = "sha256-JHjIT84dDK7jCULe4YE3CAUNE+XFoFmwzsLJk4ktF44=";
+    };
+  };
+
+  inherit (platforms.${stdenvNoCC.hostPlatform.system}) arch hash;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "debugserver";
+  version = "1.11.1";
+
+  src = fetchurl {
+    url = "https://github.com/vadimcn/codelldb/releases/download/v${finalAttrs.version}/codelldb-darwin-${arch}.vsix";
+    inherit hash;
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  buildCommand = ''
+    unzip "$src"
+
+    mkdir -p "$out/bin"
+    cp extension/lldb/bin/debugserver "$out/bin"
+  '';
+
+  dontFixup = true;
+
+  meta = {
+    description = "debugserver binary for use with LLDB";
+    homepage = "https://github.com/vadimcn/codelldb";
+    license = lib.licenses.asl20;
+    mainProgram = "debugserver";
+    maintainers = [ lib.maintainers.reckenrode ];
+    platforms = lib.platforms.darwin; # Other platforms are supported, but this is really only needed on Darwin.
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/development/compilers/llvm/common/lldb.nix b/pkgs/development/compilers/llvm/common/lldb.nix
index 01969b4c5bd5..bf8a8f6b5990 100644
--- a/pkgs/development/compilers/llvm/common/lldb.nix
+++ b/pkgs/development/compilers/llvm/common/lldb.nix
@@ -3,6 +3,7 @@
 , llvm_meta
 , release_version
 , cmake
+, debugserver
 , zlib
 , ncurses
 , swig
