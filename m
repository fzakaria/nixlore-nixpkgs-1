From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] etterna: init at 8deab33
Date: Wed, 06 Nov 2024 06:36:26 +0000
Message-ID: <353956.patch.f6cbd13f0d0c@nixpkgs.nixlore.dev>
In-Reply-To: <353956@nixpkgs.nixlore.dev>
References: <353956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353956/commits/f6cbd13f0d0c756f9ee4d49ec97cf14b982ec2f5
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pegged to same commit as the released beta clients.
should rewrite so `overrideAttrs` works better
---
 pkgs/by-name/et/etterna/package.nix | 91 +++++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/et/etterna/package.nix

diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
new file mode 100644
index 000000000000..549376032c28
--- /dev/null
+++ b/pkgs/by-name/et/etterna/package.nix
@@ -0,0 +1,91 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, writeShellScript
+
+  # dependencies
+, alsa-lib
+, clang
+, cmake
+, curl
+, libGLU
+, libjack2
+, libogg
+, mesa
+, openssl
+, xorg
+
+  # enable crash reporting. makes insecure due to dependency on python2
+  # @TODO: fix crashpad; needs depot_tools
+, enableCrashpad ? false
+, python2
+}:
+let
+  version = "8deab331e6c0e9b34eeeda363863193b26c221a4";
+
+  artifacts =
+    stdenv.mkDerivation (finalAttrs: {
+      pname = "etterna-artifacts";
+      inherit version;
+
+      src = fetchFromGitHub {
+        owner = "etternagame";
+        repo = "etterna";
+        rev = finalAttrs.version;
+        hash = "sha256-LdJDTO8c7kS8G52b0MRO4oFhZZlcsexwJl1deVz9vf0=";
+      };
+
+      nativeBuildInputs = [
+        alsa-lib
+        clang
+        cmake
+        curl
+        libGLU
+        libjack2
+        libogg
+        mesa
+        openssl
+        xorg.libX11
+        xorg.libXext
+        xorg.libXrandr
+      ]
+      # crashpad relies on python2 and depot_tools
+      ++ lib.optionals enableCrashpad [ python2 ];
+
+      cmakeFlags = lib.optionals (!enableCrashpad) [ "-D WITH_CRASHPAD=OFF" ];
+    });
+
+  wrapper = writeShellScript "etterna-wrapper" ''
+    #!/usr/bin/env sh
+
+    export ETTERNA_ROOT_DIR="$HOME/.local/share/etterna"
+    export ETTERNA_ADDITIONAL_ROOT_DIRS="${artifacts}/Etterna"
+
+    exec ${artifacts}/Etterna/Etterna "$@"
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "etterna";
+  inherit version;
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share}
+
+    # link artifacts
+    ln -s ${artifacts}/Etterna $out/share/etterna
+    ln -s ${wrapper} $out/bin/etterna
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ mib ];
+    mainProgram = "etterna";
+  };
+
+})
