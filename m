From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zig: add fetcher
Date: Fri, 06 Jun 2025 18:36:33 +0000
Message-ID: <414567.patch.9a060b90c1df@nixpkgs.nixlore.dev>
In-Reply-To: <414567@nixpkgs.nixlore.dev>
References: <414567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414567/commits/9a060b90c1dfa5e0e65f981f57b23d3a894fb2d5
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/fetcher.nix  | 32 +++++++++++++++++++++
 pkgs/development/compilers/zig/passthru.nix |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/compilers/zig/fetcher.nix

diff --git a/pkgs/development/compilers/zig/fetcher.nix b/pkgs/development/compilers/zig/fetcher.nix
new file mode 100644
index 000000000000..abb8acaa0838
--- /dev/null
+++ b/pkgs/development/compilers/zig/fetcher.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  zig,
+  runCommand,
+}:
+{
+  pname,
+  version,
+  name ? "${pname}-${version}",
+  src,
+  hash ? lib.fakeHash,
+}@args:
+runCommand "${name}-zig-deps"
+  {
+    inherit (args) src;
+
+    nativeBuildInputs = [ zig ];
+
+    outputHashAlgo = null;
+    outputHashMode = "recursive";
+    outputHash = hash;
+  }
+  ''
+    export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
+
+    runHook unpackPhase
+
+    cd $sourceRoot
+    zig build --fetch
+
+    mv $ZIG_GLOBAL_CACHE_DIR/p $out
+  ''
diff --git a/pkgs/development/compilers/zig/passthru.nix b/pkgs/development/compilers/zig/passthru.nix
index cdd4d574a763..094142fbc16e 100644
--- a/pkgs/development/compilers/zig/passthru.nix
+++ b/pkgs/development/compilers/zig/passthru.nix
@@ -30,4 +30,6 @@
   };
 
   stdenv = overrideCC stdenv zig.cc;
+
+  fetchDeps = callPackage ./fetcher.nix { inherit zig; };
 }
