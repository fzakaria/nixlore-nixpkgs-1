From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cling-ng: WIP update to latest dev revision
Date: Sat, 27 Jan 2024 04:37:27 +0000
Message-ID: <284167.patch.40ed2c20b00c@nixpkgs.nixlore.dev>
In-Reply-To: <284167@nixpkgs.nixlore.dev>
References: <284167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284167/commits/40ed2c20b00c2bfb8d8d90d4f88fba96cdc94797
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cling-ng/package.nix | 85 ++++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/cl/cling-ng/package.nix

diff --git a/pkgs/by-name/cl/cling-ng/package.nix b/pkgs/by-name/cl/cling-ng/package.nix
new file mode 100644
index 000000000000..b3d740a460c4
--- /dev/null
+++ b/pkgs/by-name/cl/cling-ng/package.nix
@@ -0,0 +1,85 @@
+{ lib
+, stdenv
+, cmake
+, fetchFromGitHub
+, ninja
+, python3
+, ncurses
+, zlib
+}:
+
+let
+  clingRepo = "cling";
+  llvmRepo = "llvm-project";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cling-ng";
+  version = "1.0-unstable-2024-01-25";
+
+  srcs = let owner = "root-project"; in [
+    (fetchFromGitHub {
+      inherit owner;
+      repo = clingRepo;
+
+      rev = "e5b63c66a608cb5585a9f6a72e3a30bfb116a9bc";
+      hash = "sha256-Z6IWP3BWagT3YGmleebFSPTgZNUIOvVSoMZMQtih0gA=";
+
+      # for v1.0
+      #rev = "refs/tags/v${finalAttrs.version}";
+      #hash = "sha256-Ye8EINzt+dyNvUIRydACXzb/xEPLm0YSkz08Xxw3xp4=";
+
+      name = clingRepo;
+    })
+    (fetchFromGitHub {
+      inherit owner;
+      repo = llvmRepo;
+
+      rev = "refs/tags/cling-llvm16-20240119-01";
+      hash = "sha256-4qpWBodfcLp3rAV4fgjj2dp49dGHMzkKsVgto3tNZgw=";
+
+      # for v1.0
+      #rev = "refs/tags/cling-llvm13-20231016-01";
+      #hash = "sha256-Unw5RzYcVYJsViaM9t+QhuBXzTY/r6qo9TDzwZkFi5c=";
+
+      name = llvmRepo;
+    })
+  ];
+
+  sourceRoot = ".";
+
+  # for when building under nix-shell
+  postUnpack = ''
+    chmod u+w -R .
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    python3
+  ];
+
+  buildInputs = [
+    ncurses
+    zlib
+  ];
+
+  cmakeDir = "../${llvmRepo}/llvm";
+
+  cmakeFlags = [
+    "-DLLVM_BUILD_TOOLS=OFF"
+    "-DLLVM_ENABLE_PROJECTS=clang"
+    "-DLLVM_EXTERNAL_CLING_SOURCE_DIR=../${clingRepo}"
+    "-DLLVM_EXTERNAL_PROJECTS=cling"
+    "-DLLVM_TARGETS_TO_BUILD=host;NVPTX"
+  ];
+
+  meta = with lib; {
+    description = "The Interactive C++ Interpreter";
+    homepage = "https://root.cern/cling/";
+    license = with licenses; [ lgpl21 ncsa ];
+    maintainers = with maintainers; [ thomasjm ];
+    platforms = platforms.unix;
+  };
+})
