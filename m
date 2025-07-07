From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rpmalloc: init at unstable
Date: Mon, 07 Jul 2025 02:47:58 +0000
Message-ID: <423081.patch.276a67c5de31@nixpkgs.nixlore.dev>
In-Reply-To: <423081@nixpkgs.nixlore.dev>
References: <423081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423081/commits/276a67c5de31e970d356013ac0a08eb8ad6d4da5
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v1.4.5 cannot be used due to lacking [1], which is needed
for the nixpkgs python3 @ 3.13.

[1]: https://github.com/mjansson/rpmalloc/commit/89e9a46618f266f8f82668e87fc16f2fef992a73

Signed-off-by: Nicholas Sielicki <nix@opensource.nslick.com>
---
 pkgs/by-name/rp/rpmalloc/package.nix | 75 ++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/rp/rpmalloc/package.nix

diff --git a/pkgs/by-name/rp/rpmalloc/package.nix b/pkgs/by-name/rp/rpmalloc/package.nix
new file mode 100644
index 000000000000..dbb5955153a0
--- /dev/null
+++ b/pkgs/by-name/rp/rpmalloc/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  ninja,
+  python3,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rpmalloc";
+  version = "unstable-2025-05-26";
+
+  src = fetchFromGitHub {
+    owner = "mjansson";
+    repo = "rpmalloc";
+    rev = "66fd705a811764035ec80f54928748d2b31a3827";
+    hash = "sha256-UBEZkeEP6YwpUIOVLc94AKq2dJS8jvcSfHMpPe88oI0=";
+  };
+
+  nativeBuildInputs = [
+    ninja
+    python3
+  ];
+  buildInputs = [ stdenv.cc ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  configurePhase =
+    let
+      # despite the `gcc' label, the gcc implementation reads standard envvars
+      # and is the best choice for a fallback. see upstream: `build/ninja/gcc.py'.
+      toolchain = if stdenv.cc.isClang then "clang" else "gcc";
+    in
+    ''
+      python3 $src/configure.py --toolchain ${toolchain} --config release
+    '';
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  checkPhase = ''
+    for testBin in bin/**/release/**/*-test ; do
+      test -x $testBin && $testBin
+    done
+  '';
+
+  installPhase =
+    ''
+      mkdir -p "''${!outputDev}/include"
+      cp -r rpmalloc "''${!outputDev}/include/rpmalloc"
+    ''
+    + (lib.optionalString stdenv.hostPlatform.hasSharedLibraries ''
+      mkdir -p $out/lib
+      for shlib in build/ninja/**/release/**/rpmalloc-*/*.so ; do
+        install $shlib $out/lib
+      done
+    '')
+    + (lib.optionalString stdenv.hostPlatform.isStatic ''
+      mkdir -p $out/lib
+      for archive in build/ninja/**/release/**/rpmalloc-*/*.a ; do
+        install $archive $out/lib
+      done
+    '');
+
+  meta = {
+    description = "Public domain cross platform lock free thread caching 16-byte aligned memory allocator implemented in C";
+    homepage = " https://github.com/mjansson/rpmalloc";
+    changelog = "https://github.com/mjansson/rpmalloc/blob/${src.rev}/CHANGELOG";
+    license = lib.licenses.bsd0;
+    maintainers = with lib.maintainers; [ sielicki ];
+    mainProgram = "rpmalloc";
+    platforms = lib.platforms.all;
+  };
+}
