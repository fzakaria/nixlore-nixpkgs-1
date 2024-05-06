From: "V3ntus" <29584664+V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] ref: remove `with lib` usages fmt: indent where needed ref: clean up buildInputs ref: pname simplified to just wazuh-agent ref: implemented build working directory ref: remove use of deprecated, bare `--replace` ref: migrate to implicit build
Date: Mon, 06 May 2024 14:37:32 +0000
Message-ID: <309573.patch.75f109a71688@nixpkgs.nixlore.dev>
In-Reply-To: <309573@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573/commits/75f109a71688e6edb77f8e1f97afd5477e12b3fb
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO: Implicit build introduced odd EOF errors. Setting a `buildPhase = ":"` seems to get rid of this issue, not sure how to proceed.
---
 .../modules/services/security/wazuh/wazuh.nix | 47 ++++------
 pkgs/by-name/wa/wazuh/package.nix             | 91 +++++++++----------
 2 files changed, 61 insertions(+), 77 deletions(-)

diff --git a/nixos/modules/services/security/wazuh/wazuh.nix b/nixos/modules/services/security/wazuh/wazuh.nix
index 7e4f3cf61175..1eaeb90d32c4 100644
--- a/nixos/modules/services/security/wazuh/wazuh.nix
+++ b/nixos/modules/services/security/wazuh/wazuh.nix
@@ -1,6 +1,5 @@
 { config, lib, pkgs, ... }:
 
-with lib;
 let
   wazuhUser = "wazuh";
   wazuhGroup = wazuhUser;
@@ -8,23 +7,22 @@ let
   cfg = config.services.wazuh;
   pkg = config.services.wazuh.package;
   generatedConfig = import ./generate-agent-config.nix { cfg = config.services.wazuh; pkgs = pkgs; };
-  rsyncPath = "${pkgs.rsync}/bin";
 in {
   options = {
     services.wazuh = {
       agent = {
-        enable = mkEnableOption "Wazuh agent";
+        enable = lib.mkEnableOption "Wazuh agent";
 
-        managerIP = mkOption {
-          type = types.str;
+        managerIP = lib.mkOption {
+          type = lib.types.nonEmptyStr;
           description = ''
             The IP address or hostname of the manager.
           '';
           example = "192.168.1.2";
         };
 
-        managerPort = mkOption {
-          type = types.port;
+        managerPort = lib.mkOption {
+          type = lib.types.port;
           description = ''
             The port the manager is listening on to receive agent traffic.
           '';
@@ -32,46 +30,35 @@ in {
           default = 1514;
         };
 
-        extraConfig = mkOption {
-          type = types.lines;
+        extraConfig = lib.mkOption {
+          type = lib.types.lines;
           description = ''
             Extra configuration values to be appended to the bottom of ossec.conf.
           '';
           default = "";
           example = ''
-          <!-- The added ossec_config root tag is required -->
-          <ossec_config>
-            <!-- Extra configuration options as needed -->
-          </ossec_config>
+            <!-- The added ossec_config root tag is required -->
+            <ossec_config>
+              <!-- Extra configuration options as needed -->
+            </ossec_config>
           '';
         };
       };
 
-      package = mkOption {
+      package = lib.mkOption {
         default = pkgs.wazuh;
-        defaultText = literalExpression "pkgs.wazuh";
-        type = types.package;
+        defaultText = lib.literalExpression "pkgs.wazuh";
+        type = lib.types.package;
         description = ''
-        The Wazuh package to use.
+          The Wazuh package to use.
         '';
       };
     };
   };
 
-  config = mkIf ( cfg.agent.enable ) {
+  config = lib.mkIf ( cfg.agent.enable ) {
     environment.systemPackages = [ pkg ];
 
-    assertions = [
-      {
-        assertion = !( cfg.agent.managerIP == "" );
-        message = "services.wazuh.agent.managerIP must be set";
-      }
-      {
-        assertion = cfg.agent.managerPort > 0 && cfg.agent.managerPort <= 65535;
-        message = "services.wazuh.agent.managerPort is set to a port out of range";
-      }
-    ];
-
     users.users.${ wazuhUser } = {
       isSystemUser = true;
       group = wazuhGroup;
@@ -85,7 +72,7 @@ in {
       "d ${stateDir} 0750 ${wazuhUser} ${wazuhGroup}"
     ];
 
-    systemd.services.wazuh-agent = mkIf cfg.agent.enable {
+    systemd.services.wazuh-agent = lib.mkIf cfg.agent.enable {
       path = [
         "/run/current-system/sw"
       ];
diff --git a/pkgs/by-name/wa/wazuh/package.nix b/pkgs/by-name/wa/wazuh/package.nix
index 34fc678c9f38..e289735c8d1b 100644
--- a/pkgs/by-name/wa/wazuh/package.nix
+++ b/pkgs/by-name/wa/wazuh/package.nix
@@ -5,11 +5,7 @@
 , autoconf
 , automake
 , cmake
-, coreutils
 , curl
-, gcc
-, gnumake
-, libcxx
 , libgcc
 , libtool
 , openssl
@@ -137,11 +133,18 @@ let
         sha256 = "sha256-KyLoWzUsffVQukCKQiUeUejf+myRqi4ftIBKsxf/vKA=";
       })
   ];
-in
-stdenv.mkDerivation rec {
-  pname = "wazuh-agent-build";
+in stdenv.mkDerivation rec {
+  pname = "wazuh-agent";
   version = "4.7.3";
 
+  meta = {
+    description = "Wazuh agent for NixOS";
+    homepage = "https://wazuh.com";
+    maintainers = builtins.attrValues {
+      inherit (lib.maintainers) V3ntus sjdwhiting;
+    };
+  };
+
   src = fetchFromGitHub {
     owner = "wazuh";
     repo = "wazuh";
@@ -149,15 +152,19 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-h9gMAjE09f6nQ9zO7wdC+fspLKE6z5tlypHzdObJRGA=";
   };
 
+  workingDirectory = "${builtins.currentSystem}-src";
+  
+  env = {
+    OSSEC_LIBS = "-lzstd";
+  };
+
   buildInputs = [
     autoconf
     automake
     cmake
-    coreutils
     curl
-    gcc
-    gnumake
-    libcxx
+    stdenv.cc.libcxx
+    stdenv.cc.coreutils_bin
     libtool
     openssl
     perl
@@ -166,26 +173,26 @@ stdenv.mkDerivation rec {
     zstd
   ];
 
-  unpackPhase = with lib.strings; ''
-    mkdir -p $out/src/src/external
-    cp --no-preserve=all -rf $src/* $out/src
-    ${(concatStringsSep "\n" (map(dep: "tar -xzf ${dep} -C $out/src/src/external") dependencies))}
+  unpackPhase = ''
+    mkdir -p $workingDirectory/src/external
+    cp --no-preserve=all -rf $src/* $workingDirectory
+    ${lib.strings.concatMapStringsSep "\n" (dep: "tar -xzf ${dep} -C $workingDirectory/src/external") dependencies}
   '';
 
   patchPhase = ''
     # Patch audit_userspace autogen.sh script
-    substituteInPlace $out/src/src/external/audit-userspace/autogen.sh \
-      --replace "cp INSTALL.tmp INSTALL" ""
+    substituteInPlace $workingDirectory/src/external/audit-userspace/autogen.sh \
+      --replace-warn "cp INSTALL.tmp INSTALL" ""
 
     # Required for OpenSSL to compile
     # Patch the script to use the Nix store path directly for Perl
-    substituteInPlace $out/src/src/external/openssl/config \
-      --replace "/usr/bin/env" "env"
+    substituteInPlace $workingDirectory/src/external/openssl/config \
+      --replace-warn "/usr/bin/env" "env"
 
     # Bypass check for tar file
-    touch $out/src/src/external/cpython.tar
+    touch $workingDirectory/src/external/cpython.tar
 
-    cat << EOF > "$out/src/etc/preloaded-vars.conf"
+    cat << EOF > "$workingDirectory/etc/preloaded-vars.conf"
     USER_LANGUAGE="en"
     USER_NO_STOP="y"
     USER_INSTALL_TYPE="agent"
@@ -201,49 +208,39 @@ stdenv.mkDerivation rec {
     USER_CA_STORE="no"
     EOF
 
-    ln -sf ${libgcc.lib}/lib/libgcc_s.so.1 $out/src/src/libgcc_s.so.1
-    ln -sf ${libgcc.lib}/lib/libstdc++.so.6 $out/src/src/libstdc++.so.6
+    ln -sf ${libgcc.lib}/lib/libgcc_s.so.1 $workingDirectory/src/libgcc_s.so.1
+    ln -sf ${libgcc.lib}/lib/libstdc++.so.6 $workingDirectory/src/libstdc++.so.6
   '';
 
-  configurePhase = ":";
+  dontConfigure = true;
 
-  buildPhase = ''
-    echo "Entering install phase"
+  makeFlags = [ "-C ${workingDirectory}/src" "TARGET=agent" "INSTALLDIR=$out" ];
 
-    echo "Running make deps..."
-    make -C $out/src/src deps
-
-    echo "Running make TARGET=agent..."
-    export OSSEC_LIBS="-lzstd"
-    make -C $out/src/src -j $(nproc) -d TARGET=agent INSTALLDIR=$out build
+  preBuild = ''
+    make -C $workingDirectory/src deps
   '';
 
-  fixupPhase = ":";
+  enableParallelBuilding = true;
+
+  dontFixup = true;
 
   installPhase = ''
-    echo "Post install"
     mkdir -p $out/{bin,etc/shared,queue,var,wodles,logs,lib,tmp,agentless,active-response}
 
     # Bypass root check
-    substituteInPlace $out/src/install.sh \
-      --replace "Xroot" "Xnixbld"
-    chmod u+x $out/src/install.sh
+    substituteInPlace $workingDirectory/install.sh \
+      --replace-warn "Xroot" "Xnixbld"
+    chmod u+x $workingDirectory/install.sh
 
     # Allow files to copy over even if permissions are not changed
-    substituteInPlace $out/src/src/init/inst-functions.sh \
-      --replace "WAZUH_GROUP='wazuh'" "WAZUH_GROUP='nixbld'" \
-      --replace "WAZUH_USER='wazuh'" "WAZUH_USER='nixbld'"
+    substituteInPlace $workingDirectory/src/init/inst-functions.sh \
+      --replace-warn "WAZUH_GROUP='wazuh'" "WAZUH_GROUP='nixbld'" \
+      --replace-warn "WAZUH_USER='wazuh'" "WAZUH_USER='nixbld'"
 
-    cd $out/src # Must run install from src
+    cd $workingDirectory # Must run install from src
     INSTALLDIR=$out USER_DIR=$out ./install.sh binary-install
 
     chmod u+x $out/bin/* $out/active-response/bin/*
     rm -rf $out/src # Remove src
   '';
-
-  meta = with lib; {
-    description = "Wazuh agent for NixOS";
-    homepage = "https://wazuh.com";
-    maintainers = with maintainers; [ V3ntus sjdwhiting ];
-  };
 }
