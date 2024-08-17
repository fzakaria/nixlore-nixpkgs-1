From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amdvlk: move to pkgs/by-name
Date: Sat, 17 Aug 2024 17:13:29 +0000
Message-ID: <335424.patch.a72194fa1a08@nixpkgs.nixlore.dev>
In-Reply-To: <335424@nixpkgs.nixlore.dev>
References: <335424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335424/commits/a72194fa1a08c5daa027c74a0cfb53a7d3e5e1ba
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amdvlk/package.nix            | 138 ++++++++++++++++++
 pkgs/by-name/am/amdvlk/test.nix               |  49 +++++++
 pkgs/development/libraries/amdvlk/default.nix | 136 -----------------
 pkgs/development/libraries/amdvlk/test.nix    |  49 -------
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 187 insertions(+), 187 deletions(-)
 create mode 100644 pkgs/by-name/am/amdvlk/package.nix
 create mode 100644 pkgs/by-name/am/amdvlk/test.nix
 delete mode 100644 pkgs/development/libraries/amdvlk/default.nix
 delete mode 100644 pkgs/development/libraries/amdvlk/test.nix

diff --git a/pkgs/by-name/am/amdvlk/package.nix b/pkgs/by-name/am/amdvlk/package.nix
new file mode 100644
index 000000000000..2b67caeb7fd2
--- /dev/null
+++ b/pkgs/by-name/am/amdvlk/package.nix
@@ -0,0 +1,138 @@
+{
+  stdenv,
+  callPackage,
+  lib,
+  fetchRepoProject,
+  writeScript,
+  cmake,
+  directx-shader-compiler,
+  glslang,
+  ninja,
+  patchelf,
+  perl,
+  pkg-config,
+  python3,
+  expat,
+  libdrm,
+  ncurses,
+  openssl,
+  wayland,
+  xorg,
+  zlib,
+}:
+let
+
+  suffix = if stdenv.system == "x86_64-linux" then "64" else "32";
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "amdvlk";
+  version = "2024.Q3.1";
+
+  src = fetchRepoProject {
+    name = "amdvlk-src";
+    manifest = "https://github.com/GPUOpen-Drivers/AMDVLK.git";
+    rev = "refs/tags/v-${finalAttrs.version}";
+    sha256 = "IZYv9ZfpIllYUhJ3f7AOFmSl7OfWWY8doaG8pe3GE+4=";
+  };
+
+  buildInputs =
+    [
+      expat
+      libdrm
+      ncurses
+      openssl
+      wayland
+      zlib
+    ]
+    ++ (with xorg; [
+      libX11
+      libxcb
+      xcbproto
+      libXext
+      libXrandr
+      libXft
+      libxshmfence
+    ]);
+
+  nativeBuildInputs =
+    [
+      cmake
+      directx-shader-compiler
+      glslang
+      ninja
+      patchelf
+      perl
+      pkg-config
+      python3
+    ]
+    ++ (with python3.pkgs; [
+      jinja2
+      ruamel-yaml
+    ]);
+
+  rpath = lib.makeLibraryPath (
+    [
+      libdrm
+      openssl
+      stdenv.cc.cc.lib
+      zlib
+    ]
+    ++ (with xorg; [
+      libX11
+      libxcb
+      libxshmfence
+    ])
+  );
+
+  cmakeDir = "../drivers/xgl";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t $out/lib icd/amdvlk${suffix}.so
+    install -Dm644 -t $out/share/vulkan/icd.d icd/amd_icd${suffix}.json
+    install -Dm644 -t $out/share/vulkan/implicit_layer.d icd/amd_icd${suffix}.json
+
+    patchelf --set-rpath "$rpath" $out/lib/amdvlk${suffix}.so
+
+    runHook postInstall
+  '';
+
+  # Keep the rpath, otherwise vulkaninfo and vkcube segfault
+  dontPatchELF = true;
+
+  passthru.updateScript = writeScript "update.sh" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p coreutils curl gnused jq common-updater-scripts
+
+    packagePath="pkgs/by-name/am/amdvlk/package.nix"
+
+    function setHash() {
+      sed -i $packagePath -e 's,sha256 = "[^'"'"'"]*",sha256 = "'"$1"'",'
+    }
+
+    version="$(curl -sL "https://api.github.com/repos/GPUOpen-Drivers/AMDVLK/releases?per_page=1" | jq '.[0].tag_name | split("-") | .[1]' --raw-output)"
+    sed -i $packagePath -e 's/version = "[^'"'"'"]*"/version = "'"$version"'"/'
+
+    setHash "$(nix-instantiate --eval -A lib.fakeSha256 | xargs echo)"
+    hash="$(nix to-base64 $(nix-build -A amdvlk 2>&1 | tail -n3 | grep 'got:' | cut -d: -f2- | xargs echo || true))"
+    setHash "$hash"
+  '';
+
+  passthru.impureTests = {
+    amdvlk = callPackage ./test.nix { };
+  };
+
+  meta = {
+    description = "AMD Open Source Driver For Vulkan";
+    homepage = "https://github.com/GPUOpen-Drivers/AMDVLK";
+    changelog = "https://github.com/GPUOpen-Drivers/AMDVLK/releases/tag/v-${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    maintainers = with lib.maintainers; [ Flakebi ];
+  };
+})
diff --git a/pkgs/by-name/am/amdvlk/test.nix b/pkgs/by-name/am/amdvlk/test.nix
new file mode 100644
index 000000000000..e76e6dce9eaf
--- /dev/null
+++ b/pkgs/by-name/am/amdvlk/test.nix
@@ -0,0 +1,49 @@
+{ lib, makeImpureTest, coreutils, amdvlk, vulkan-tools }:
+makeImpureTest {
+  name = "amdvlk";
+  testedPackage = "amdvlk";
+
+  sandboxPaths = [ "/sys" "/dev/dri" ];
+
+  nativeBuildInputs = [ vulkan-tools ];
+
+  VK_ICD_FILENAMES = "${amdvlk}/share/vulkan/icd.d/amd_icd64.json";
+  XDG_RUNTIME_DIR = "/tmp";
+
+  # AMDVLK needs access to /dev/dri/card0 (or another card), but normally it is rw-rw----
+  # Change the permissions to be rw for everyone
+  prepareRunCommands = ''
+    function reset_perms()
+    {
+      # Reset permissions to previous state
+      for card in /dev/dri/card*; do
+        sudo ${coreutils}/bin/chmod "0''${cardPerms[$card]}" $card
+      done
+    }
+
+    # Save permissions on /dev/dri/card*
+    declare -A cardPerms
+    for card in /dev/dri/card*; do
+      cardPerms[$card]=$(stat -c "%a" $card)
+    done
+
+    sudo ${coreutils}/bin/chmod o+rw /dev/dri/card*
+    trap reset_perms EXIT
+  '';
+
+  testScript = ''
+    # Check that there is at least one card with write-access
+    if ! ls -l /dev/dri/card* | cut -b8-9 | grep -q rw; then
+      echo 'AMDVLK needs rw access to /dev/dri/card0 or a fitting card, please run `sudo chmod o+rw /dev/dri/card*`'
+      exit 1
+    fi
+
+    vulkaninfo --summary
+    echo "Checking version"
+    vulkaninfo --summary | grep '= ${amdvlk.version}'
+  '';
+
+  meta = with lib.maintainers; {
+    maintainers = [ Flakebi ];
+  };
+}
diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
deleted file mode 100644
index cba41961ea73..000000000000
--- a/pkgs/development/libraries/amdvlk/default.nix
+++ /dev/null
@@ -1,136 +0,0 @@
-{
-  stdenv,
-  callPackage,
-  lib,
-  fetchRepoProject,
-  writeScript,
-  cmake,
-  directx-shader-compiler,
-  glslang,
-  ninja,
-  patchelf,
-  perl,
-  pkg-config,
-  python3,
-  expat,
-  libdrm,
-  ncurses,
-  openssl,
-  wayland,
-  xorg,
-  zlib,
-}:
-let
-
-  suffix = if stdenv.system == "x86_64-linux" then "64" else "32";
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "amdvlk";
-  version = "2024.Q3.1";
-
-  src = fetchRepoProject {
-    name = "amdvlk-src";
-    manifest = "https://github.com/GPUOpen-Drivers/AMDVLK.git";
-    rev = "refs/tags/v-${finalAttrs.version}";
-    sha256 = "IZYv9ZfpIllYUhJ3f7AOFmSl7OfWWY8doaG8pe3GE+4=";
-  };
-
-  buildInputs =
-    [
-      expat
-      libdrm
-      ncurses
-      openssl
-      wayland
-      zlib
-    ]
-    ++ (with xorg; [
-      libX11
-      libxcb
-      xcbproto
-      libXext
-      libXrandr
-      libXft
-      libxshmfence
-    ]);
-
-  nativeBuildInputs =
-    [
-      cmake
-      directx-shader-compiler
-      glslang
-      ninja
-      patchelf
-      perl
-      pkg-config
-      python3
-    ]
-    ++ (with python3.pkgs; [
-      jinja2
-      ruamel-yaml
-    ]);
-
-  rpath = lib.makeLibraryPath (
-    [
-      libdrm
-      openssl
-      stdenv.cc.cc.lib
-      zlib
-    ]
-    ++ (with xorg; [
-      libX11
-      libxcb
-      libxshmfence
-    ])
-  );
-
-  cmakeDir = "../drivers/xgl";
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 -t $out/lib icd/amdvlk${suffix}.so
-    install -Dm644 -t $out/share/vulkan/icd.d icd/amd_icd${suffix}.json
-    install -Dm644 -t $out/share/vulkan/implicit_layer.d icd/amd_icd${suffix}.json
-
-    patchelf --set-rpath "$rpath" $out/lib/amdvlk${suffix}.so
-
-    runHook postInstall
-  '';
-
-  # Keep the rpath, otherwise vulkaninfo and vkcube segfault
-  dontPatchELF = true;
-
-  passthru.updateScript = writeScript "update.sh" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p coreutils curl gnused jq common-updater-scripts
-
-    function setHash() {
-      sed -i "pkgs/development/libraries/amdvlk/default.nix" -e 's,sha256 = "[^'"'"'"]*",sha256 = "'"$1"'",'
-    }
-
-    version="$(curl -sL "https://api.github.com/repos/GPUOpen-Drivers/AMDVLK/releases?per_page=1" | jq '.[0].tag_name | split("-") | .[1]' --raw-output)"
-    sed -i "pkgs/development/libraries/amdvlk/default.nix" -e 's/version = "[^'"'"'"]*"/version = "'"$version"'"/'
-
-    setHash "$(nix-instantiate --eval -A lib.fakeSha256 | xargs echo)"
-    hash="$(nix to-base64 $(nix-build -A amdvlk 2>&1 | tail -n3 | grep 'got:' | cut -d: -f2- | xargs echo || true))"
-    setHash "$hash"
-  '';
-
-  passthru.impureTests = {
-    amdvlk = callPackage ./test.nix { };
-  };
-
-  meta = {
-    description = "AMD Open Source Driver For Vulkan";
-    homepage = "https://github.com/GPUOpen-Drivers/AMDVLK";
-    changelog = "https://github.com/GPUOpen-Drivers/AMDVLK/releases/tag/v-${finalAttrs.version}";
-    license = lib.licenses.mit;
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-    maintainers = with lib.maintainers; [ Flakebi ];
-  };
-})
diff --git a/pkgs/development/libraries/amdvlk/test.nix b/pkgs/development/libraries/amdvlk/test.nix
deleted file mode 100644
index e76e6dce9eaf..000000000000
--- a/pkgs/development/libraries/amdvlk/test.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib, makeImpureTest, coreutils, amdvlk, vulkan-tools }:
-makeImpureTest {
-  name = "amdvlk";
-  testedPackage = "amdvlk";
-
-  sandboxPaths = [ "/sys" "/dev/dri" ];
-
-  nativeBuildInputs = [ vulkan-tools ];
-
-  VK_ICD_FILENAMES = "${amdvlk}/share/vulkan/icd.d/amd_icd64.json";
-  XDG_RUNTIME_DIR = "/tmp";
-
-  # AMDVLK needs access to /dev/dri/card0 (or another card), but normally it is rw-rw----
-  # Change the permissions to be rw for everyone
-  prepareRunCommands = ''
-    function reset_perms()
-    {
-      # Reset permissions to previous state
-      for card in /dev/dri/card*; do
-        sudo ${coreutils}/bin/chmod "0''${cardPerms[$card]}" $card
-      done
-    }
-
-    # Save permissions on /dev/dri/card*
-    declare -A cardPerms
-    for card in /dev/dri/card*; do
-      cardPerms[$card]=$(stat -c "%a" $card)
-    done
-
-    sudo ${coreutils}/bin/chmod o+rw /dev/dri/card*
-    trap reset_perms EXIT
-  '';
-
-  testScript = ''
-    # Check that there is at least one card with write-access
-    if ! ls -l /dev/dri/card* | cut -b8-9 | grep -q rw; then
-      echo 'AMDVLK needs rw access to /dev/dri/card0 or a fitting card, please run `sudo chmod o+rw /dev/dri/card*`'
-      exit 1
-    fi
-
-    vulkaninfo --summary
-    echo "Checking version"
-    vulkaninfo --summary | grep '= ${amdvlk.version}'
-  '';
-
-  meta = with lib.maintainers; {
-    maintainers = [ Flakebi ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20f4696d8e66..b7f7096e8ebf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19431,8 +19431,6 @@ with pkgs;
   allegro4 = callPackage ../development/libraries/allegro { };
   allegro5 = callPackage ../development/libraries/allegro/5.nix { };
 
-  amdvlk = callPackage ../development/libraries/amdvlk { };
-
   amf-headers = callPackage ../development/libraries/amf-headers { };
 
   aml = callPackage ../development/libraries/aml { };
