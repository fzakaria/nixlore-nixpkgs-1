From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lua-language-server: move to by-name
Date: Sun, 10 Nov 2024 18:16:33 +0000
Message-ID: <355032.patch.7a8b3c91eb04@nixpkgs.nixlore.dev>
In-Reply-To: <355032@nixpkgs.nixlore.dev>
References: <355032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355032/commits/7a8b3c91eb0417078ccd0c1913d0c8048ee99ead
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lu/lua-language-server/package.nix        | 113 ++++++++++++++++++
 .../lua-language-server/default.nix           | 109 -----------------
 pkgs/top-level/all-packages.nix               |   5 -
 3 files changed, 113 insertions(+), 114 deletions(-)
 create mode 100644 pkgs/by-name/lu/lua-language-server/package.nix
 delete mode 100644 pkgs/development/tools/language-servers/lua-language-server/default.nix

diff --git a/pkgs/by-name/lu/lua-language-server/package.nix b/pkgs/by-name/lu/lua-language-server/package.nix
new file mode 100644
index 000000000000..03dda4ccef73
--- /dev/null
+++ b/pkgs/by-name/lu/lua-language-server/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  ninja,
+  makeWrapper,
+
+  # buildInputs
+  apple-sdk_11,
+  darwinMinVersionHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lua-language-server";
+  version = "3.12.0";
+
+  src = fetchFromGitHub {
+    owner = "luals";
+    repo = "lua-language-server";
+    rev = finalAttrs.version;
+    hash = "sha256-wyQ4oXGemoT5QVZughFKd386RjzlW4ArtQL0ofMnhpU=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    ninja
+    makeWrapper
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.ditto
+    # aligned_alloc
+    apple-sdk_11
+    (darwinMinVersionHook "10.15")
+  ];
+
+  postPatch =
+    ''
+      # filewatch tests are failing on darwin
+      # this feature is not used in lua-language-server
+      sed -i /filewatch/d 3rd/bee.lua/test/test.lua
+
+      # flaky tests on linux
+      # https://github.com/LuaLS/lua-language-server/issues/2926
+      sed -i /load-relative-library/d test/tclient/init.lua
+
+      pushd 3rd/luamake
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # This package uses the program clang for C and C++ files. The language
+      # is selected via the command line argument -std, but this do not work
+      # in combination with the nixpkgs clang wrapper. Therefor we have to
+      # find all c++ compiler statements and replace $cc (which expands to
+      # clang) with clang++.
+      sed -i compile/ninja/macos.ninja \
+        -e '/c++/s,$cc,clang++,' \
+        -e '/test.lua/s,= .*,= true,' \
+        -e '/ldl/s,$cc,clang++,'
+      sed -i scripts/compiler/gcc.lua \
+        -e '/cxx_/s,$cc,clang++,'
+    '';
+
+  ninjaFlags = [
+    "-fcompile/ninja/${if stdenv.hostPlatform.isDarwin then "macos" else "linux"}.ninja"
+  ];
+
+  postBuild = ''
+    popd
+    ./3rd/luamake/luamake rebuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dt "$out"/share/lua-language-server/bin bin/lua-language-server
+    install -m644 -t "$out"/share/lua-language-server/bin bin/*.*
+    install -m644 -t "$out"/share/lua-language-server {debugger,main}.lua
+    cp -r locale meta script "$out"/share/lua-language-server
+
+    # necessary for --version to work:
+    install -m644 -t "$out"/share/lua-language-server changelog.md
+
+    makeWrapper "$out"/share/lua-language-server/bin/lua-language-server \
+      $out/bin/lua-language-server \
+      --add-flags "-E $out/share/lua-language-server/main.lua \
+      --logpath=\''${XDG_CACHE_HOME:-\$HOME/.cache}/lua-language-server/log \
+      --metapath=\''${XDG_CACHE_HOME:-\$HOME/.cache}/lua-language-server/meta"
+
+    runHook postInstall
+  '';
+
+  # some tests require local networking
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Language server that offers Lua language support";
+    homepage = "https://github.com/luals/lua-language-server";
+    changelog = "https://github.com/LuaLS/lua-language-server/blob/${finalAttrs.version}/changelog.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      figsoda
+      gepbird
+      sei40kr
+    ];
+    mainProgram = "lua-language-server";
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+})
diff --git a/pkgs/development/tools/language-servers/lua-language-server/default.nix b/pkgs/development/tools/language-servers/lua-language-server/default.nix
deleted file mode 100644
index 88bde6ddfec8..000000000000
--- a/pkgs/development/tools/language-servers/lua-language-server/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  ninja,
-  makeWrapper,
-  CoreFoundation,
-  Foundation,
-  ditto,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lua-language-server";
-  version = "3.12.0";
-
-  src = fetchFromGitHub {
-    owner = "luals";
-    repo = "lua-language-server";
-    rev = finalAttrs.version;
-    hash = "sha256-wyQ4oXGemoT5QVZughFKd386RjzlW4ArtQL0ofMnhpU=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    ninja
-    makeWrapper
-  ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    CoreFoundation
-    Foundation
-    ditto
-  ];
-
-  postPatch =
-    ''
-      # filewatch tests are failing on darwin
-      # this feature is not used in lua-language-server
-      sed -i /filewatch/d 3rd/bee.lua/test/test.lua
-
-      # flaky tests on linux
-      # https://github.com/LuaLS/lua-language-server/issues/2926
-      sed -i /load-relative-library/d test/tclient/init.lua
-
-      pushd 3rd/luamake
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # This package uses the program clang for C and C++ files. The language
-      # is selected via the command line argument -std, but this do not work
-      # in combination with the nixpkgs clang wrapper. Therefor we have to
-      # find all c++ compiler statements and replace $cc (which expands to
-      # clang) with clang++.
-      sed -i compile/ninja/macos.ninja \
-        -e '/c++/s,$cc,clang++,' \
-        -e '/test.lua/s,= .*,= true,' \
-        -e '/ldl/s,$cc,clang++,'
-      sed -i scripts/compiler/gcc.lua \
-        -e '/cxx_/s,$cc,clang++,'
-    '';
-
-  ninjaFlags = [
-    "-fcompile/ninja/${if stdenv.hostPlatform.isDarwin then "macos" else "linux"}.ninja"
-  ];
-
-  postBuild = ''
-    popd
-    ./3rd/luamake/luamake rebuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dt "$out"/share/lua-language-server/bin bin/lua-language-server
-    install -m644 -t "$out"/share/lua-language-server/bin bin/*.*
-    install -m644 -t "$out"/share/lua-language-server {debugger,main}.lua
-    cp -r locale meta script "$out"/share/lua-language-server
-
-    # necessary for --version to work:
-    install -m644 -t "$out"/share/lua-language-server changelog.md
-
-    makeWrapper "$out"/share/lua-language-server/bin/lua-language-server \
-      $out/bin/lua-language-server \
-      --add-flags "-E $out/share/lua-language-server/main.lua \
-      --logpath=\''${XDG_CACHE_HOME:-\$HOME/.cache}/lua-language-server/log \
-      --metapath=\''${XDG_CACHE_HOME:-\$HOME/.cache}/lua-language-server/meta"
-
-    runHook postInstall
-  '';
-
-  # some tests require local networking
-  __darwinAllowLocalNetworking = true;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Language server that offers Lua language support";
-    homepage = "https://github.com/luals/lua-language-server";
-    changelog = "https://github.com/LuaLS/lua-language-server/blob/${finalAttrs.version}/changelog.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      figsoda
-      gepbird
-      sei40kr
-    ];
-    mainProgram = "lua-language-server";
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2f0a06c379b..eb51e31f4a13 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7929,11 +7929,6 @@ with pkgs;
 
   fortran-language-server = python3.pkgs.callPackage ../development/tools/language-servers/fortran-language-server { };
 
-  lua-language-server = darwin.apple_sdk_11_0.callPackage ../development/tools/language-servers/lua-language-server {
-    inherit (darwin.apple_sdk_11_0.frameworks) CoreFoundation Foundation;
-    inherit (darwin) ditto;
-  };
-
   inherit (callPackages ../development/tools/language-servers/nixd {
     llvmPackages = llvmPackages_16;
     nix = nixVersions.nix_2_19;
