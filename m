From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] etterna: refactor to use one derivation
Date: Wed, 06 Nov 2024 06:36:27 +0000
Message-ID: <353956.patch.fcd426528b3a@nixpkgs.nixlore.dev>
In-Reply-To: <353956@nixpkgs.nixlore.dev>
References: <353956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353956/commits/fcd426528b3a602643fc5bae1b8ff9af6fce5b3e
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the wrapper is really weird though and i don't like it.
---
 pkgs/by-name/et/etterna/package.nix | 105 +++++++++++++++-------------
 1 file changed, 55 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
index 549376032c28..b985e21619a7 100644
--- a/pkgs/by-name/et/etterna/package.nix
+++ b/pkgs/by-name/et/etterna/package.nix
@@ -20,72 +20,77 @@
 , enableCrashpad ? false
 , python2
 }:
-let
-  version = "8deab331e6c0e9b34eeeda363863193b26c221a4";
 
-  artifacts =
-    stdenv.mkDerivation (finalAttrs: {
-      pname = "etterna-artifacts";
-      inherit version;
-
-      src = fetchFromGitHub {
-        owner = "etternagame";
-        repo = "etterna";
-        rev = finalAttrs.version;
-        hash = "sha256-LdJDTO8c7kS8G52b0MRO4oFhZZlcsexwJl1deVz9vf0=";
-      };
-
-      nativeBuildInputs = [
-        alsa-lib
-        clang
-        cmake
-        curl
-        libGLU
-        libjack2
-        libogg
-        mesa
-        openssl
-        xorg.libX11
-        xorg.libXext
-        xorg.libXrandr
-      ]
-      # crashpad relies on python2 and depot_tools
-      ++ lib.optionals enableCrashpad [ python2 ];
-
-      cmakeFlags = lib.optionals (!enableCrashpad) [ "-D WITH_CRASHPAD=OFF" ];
-    });
-
-  wrapper = writeShellScript "etterna-wrapper" ''
-    #!/usr/bin/env sh
-
-    export ETTERNA_ROOT_DIR="$HOME/.local/share/etterna"
-    export ETTERNA_ADDITIONAL_ROOT_DIRS="${artifacts}/Etterna"
-
-    exec ${artifacts}/Etterna/Etterna "$@"
-  '';
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "etterna";
-  inherit version;
+  version = "8deab331e6c0e9b34eeeda363863193b26c221a4";
 
-  dontUnpack = true;
+  src = fetchFromGitHub {
+    owner = "etternagame";
+    repo = "etterna";
+    rev = finalAttrs.version;
+    hash = "sha256-LdJDTO8c7kS8G52b0MRO4oFhZZlcsexwJl1deVz9vf0=";
+  };
+
+  nativeBuildInputs = [
+    alsa-lib
+    clang
+    cmake
+    curl
+    libGLU
+    libjack2
+    libogg
+    mesa
+    openssl
+    xorg.libX11
+    xorg.libXext
+    xorg.libXrandr
+  ]
+  # crashpad relies on python2 and depot_tools
+  ++ lib.optionals enableCrashpad [ python2 ];
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{bin,share}
+    mkdir -p $out/{bin,share/etterna}
+
+    # copy select necessary game files into virtual fs
+    for dir in \
+      Announcers Assets BGAnimations \
+      BackgroundEffects BackgroundTransitions \
+      Data GameTools NoteSkins Scripts \
+      Songs Themes
+    do
+      cp -r "/build/source/$dir" "$out/share/etterna/$dir"
+    done
+
+    # copy binary
+    cp /build/source/Etterna $out/bin/etterna-unwrapped
 
-    # link artifacts
-    ln -s ${artifacts}/Etterna $out/share/etterna
-    ln -s ${wrapper} $out/bin/etterna
+    # wacky insertion of wrapper directly into phase, so that $out is set
+    cat > $out/bin/etterna << EOF
+      #!${stdenv.shell}
+
+      export ETTERNA_ROOT_DIR="\$HOME/.local/share/etterna"
+      export ETTERNA_ADDITIONAL_ROOT_DIRS="$out/share/etterna"
+
+      echo "HOME: \$HOME"
+      echo "PWD: \$(pwd)"
+      echo "ETTERNA_ADDITIONAL_ROOT_DIRS: \$ETTERNA_ADDITIONAL_ROOT_DIRS"
+
+      exec $out/bin/etterna-unwrapped "\$@"
+    EOF
+
+    chmod +x $out/bin/etterna
 
     runHook postInstall
   '';
 
+  cmakeFlags = lib.optionals (!enableCrashpad) [ "-D WITH_CRASHPAD=OFF" ];
+
   meta = with lib; {
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ mib ];
     mainProgram = "etterna";
   };
-
 })
