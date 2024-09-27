From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beef: init at 0.43.5
Date: Fri, 27 Sep 2024 19:07:11 +0000
Message-ID: <344933.patch.a0ec46b976d0@nixpkgs.nixlore.dev>
In-Reply-To: <344933@nixpkgs.nixlore.dev>
References: <344933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344933/commits/a0ec46b976d01d029c4ae99ee5a743c358b52745
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beef/disable-tests.patch |  19 +++++
 pkgs/by-name/be/beef/package.nix         | 101 +++++++++++++++++++++++
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/be/beef/disable-tests.patch
 create mode 100644 pkgs/by-name/be/beef/package.nix

diff --git a/pkgs/by-name/be/beef/disable-tests.patch b/pkgs/by-name/be/beef/disable-tests.patch
new file mode 100644
index 000000000000..d66c1eff9a2a
--- /dev/null
+++ b/pkgs/by-name/be/beef/disable-tests.patch
@@ -0,0 +1,19 @@
+diff --git a/bin/build.sh b/bin/build.sh
+index 18dc459d..b03f3baf 100755
+--- a/bin/build.sh
++++ b/bin/build.sh
+@@ -124,8 +124,6 @@ echo Building BeefBuild_bootd
+ ../../jbuild_d/Debug/bin/BeefBoot --out="BeefBuild_bootd" --src=../src --src=../../BeefBuild/src --src=../../BeefLibs/corlib/src --src=../../BeefLibs/Beefy2D/src --define=CLI --define=DEBUG --startup=BeefBuild.Program --linkparams="./libBeefRT_d.a ./libIDEHelper_d.a ./libBeefySysLib_d.a ./libhunspell.$LIBEXT $(< ../../IDE/dist/IDEHelper_libs_d.txt) $LINKOPTS"
+ echo Building BeefBuild_d
+ ./BeefBuild_bootd -clean -proddir=../../BeefBuild -config=Debug
+-echo Testing IDEHelper/Tests in BeefBuild_d
+-./BeefBuild_d -proddir=../../IDEHelper/Tests -test
+ 
+ ### RELEASE ###
+ 
+@@ -133,5 +133,3 @@ echo Building BeefBuild_boot
+ ../../jbuild/Release/bin/BeefBoot --out="BeefBuild_boot" --src=../src --src=../../BeefBuild/src --src=../../BeefLibs/corlib/src --src=../../BeefLibs/Beefy2D/src --define=CLI --startup=BeefBuild.Program --linkparams="./libBeefRT.a ./libIDEHelper.a ./libBeefySysLib.a ./libhunspell.$LIBEXT $(< ../../IDE/dist/IDEHelper_libs.txt) $LINKOPTS"
+ echo Building BeefBuild
+ ./BeefBuild_boot -clean -proddir=../../BeefBuild -config=Release
+-echo Testing IDEHelper/Tests in BeefBuild
+-./BeefBuild -proddir=../../IDEHelper/Tests -test
diff --git a/pkgs/by-name/be/beef/package.nix b/pkgs/by-name/be/beef/package.nix
new file mode 100644
index 000000000000..be867ce1ce6e
--- /dev/null
+++ b/pkgs/by-name/be/beef/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  llvmPackages_18,
+}:
+
+let
+  inherit (llvmPackages_18) libllvm;
+in
+stdenv.mkDerivation rec {
+  pname = "beef";
+  version = "0.43.5";
+
+  src = fetchFromGitHub {
+    owner = "beefytech";
+    repo = "Beef";
+    tag = version;
+    hash = "sha256-h3ptdcpDyaeC82sKSwz7wVA93UiXYu4JWbBKzybGjFg=";
+  };
+
+  patches = [
+    # Disable testing after building
+    # Running the tests gives missing symbol errors in the test binary
+    ./disable-tests.patch
+  ];
+
+  postPatch = ''
+    # upstream hardcodes the platform triple, but ours is slightly different
+    # this makes libffi headers findable
+    # TODO: come up with a better solution than this
+    substituteInPlace BeefRT/CMakeLists.txt \
+      --replace-fail 'unknown-linux-gnu' 'pc-linux-gnu'
+
+    # TODO: make sure the other path (/usr/bin/clang++) is replaced with a non-existent path
+    substituteInPlace BeefBoot/BootApp.cpp IDE/src/BuildContext.bf IDEHelper/Tests/BeefProj.toml \
+      --replace-fail '/usr/bin/c++' '${stdenv.cc}/bin/c++'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    libllvm # the package uses llvm-config to check llvm version correctness
+  ];
+
+  buildInputs = [
+    libllvm
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    # TODO: set DYLD_LIBRARY_PATH on darwin?
+    # LD_LIBRARY_PATH is set so that libhunspell.so can be found
+    export LD_LIBRARY_PATH="$(pwd)/IDE/dist"
+    . bin/build.sh
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # the _d suffix is for debug binaries
+    # the libBeefRT archives need to be located next to the main binaries
+    install -Dm755 BeefBuild{,_d} -t "$out"/lib/beef
+    install -Dm644 libBeefRT{,_d}.a -t "$out"/lib/beef
+    install -Dm755 libhunspell.* -t "$out"/lib
+
+    mkdir -p "$out"/bin
+    ln -s "$out"/lib/beef/BeefBuild{,_d} "$out"/bin
+
+    # make BeefBuild able to resolve the default libraries
+    cp -r ../../BeefLibs "$out"/lib/beef/BeefLibs
+    cat > "$out"/lib/beef/BeefConfig.toml << EOF
+    Version = 1
+    UnversionedLibDirs = ["$out/lib/beef/BeefLibs"]
+    EOF
+
+    runHook postInstall
+  '';
+
+  meta = {
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "Open source performance-oriented compiled programming language";
+    homepage = "https://www.beeflang.org/";
+    license = lib.licenses.mit;
+    mainProgram = "BeefBuild";
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
+  };
+}
