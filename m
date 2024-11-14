From: "Sam Connelly" <myclevorname@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm-ez80: init at 0-unstable-2023-12-13
Date: Thu, 14 Nov 2024 22:44:51 +0000
Message-ID: <356022.patch.496cc5a6d05e@nixpkgs.nixlore.dev>
In-Reply-To: <356022@nixpkgs.nixlore.dev>
References: <356022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356022/commits/496cc5a6d05e244bab4c144ec5783bae0fd25970
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llvm-ez80/package.nix | 68 +++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ll/llvm-ez80/package.nix

diff --git a/pkgs/by-name/ll/llvm-ez80/package.nix b/pkgs/by-name/ll/llvm-ez80/package.nix
new file mode 100644
index 000000000000..a2d3e39573ec
--- /dev/null
+++ b/pkgs/by-name/ll/llvm-ez80/package.nix
@@ -0,0 +1,68 @@
+{
+  stdenv,
+  cmake,
+  python3,
+  lib,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "llvm-ez80";
+  version = "0-unstable";
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  src = fetchFromGitHub {
+    owner = "jacobly0";
+    repo = "llvm-project";
+    rev = "005a99ce2569373524bd881207aa4a1e98a2b238";
+    hash = "sha256-g9AVQF48HvaOzwm6Fr935+2+Ch+nvUV2afygb3iUflw=";
+  };
+
+  patchPhase = ''
+    chmod +w --recursive /build/${finalAttrs.src.name}
+  '';
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DLLVM_ENABLE_PROJECTS=clang"
+    "-DLLVM_TARGETS_TO_BUILD="
+    "-DLLVM_EXPERIMENTAL_TARGETS_TO_BUILD=Z80"
+  ];
+  buildFlags = [
+    "llvm-link"
+    "clang"
+  ];
+
+  sourceRoot = finalAttrs.src.name + "/llvm";
+
+  doCheck = false;
+
+  installPhase =
+    let
+      binDir = "/build/${finalAttrs.sourceRoot}/build/bin";
+    in
+    ''
+      mkdir -p $out/bin
+      cp ${binDir}/llvm-link $out/bin/ez80-link
+      cp ${binDir}/clang $out/bin/ez80-clang
+    '';
+
+  meta = {
+    description = "A compiler and linker for (e)Z80 targets.";
+    longDescription = ''
+      This package provides a compiler and linker for (e)Z80 targets
+      based on the LLVM toolchain.
+      Originally designed for the TI-84 Plus CE, this also works for the Agon Light.
+
+      This does not provide fasmg or any include files to build the programs.
+      Please install a toolchain, such as the CE C toolchain.
+    '';
+    homepage = "https://github.com/jacobly0/llvm-project";
+    license = lib.licenses.asl20-llvm;
+    maintainers = with lib.maintainers; [ clevor ];
+    platforms = lib.platforms.unix;
+  };
+})
