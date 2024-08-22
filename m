From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] virtualisation/docker: fix nvidia wrapper
Date: Thu, 22 Aug 2024 21:31:26 +0000
Message-ID: <336626.patch.50e7e1355b24@nixpkgs.nixlore.dev>
In-Reply-To: <336626@nixpkgs.nixlore.dev>
References: <336626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336626/commits/50e7e1355b241fcc5b75057b8e0a6de175b1e6e0
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although CDI should be used in order to not require container runtime
wrappers anymore, fix the nvidia-container-runtime integration with
Docker for cases when Docker < 25.

(cherry picked from commit f7b4d57421d67baf096e0b46168699e774067812)
---
 nixos/modules/virtualisation/docker.nix       |  6 ++-
 .../nv/nvidia-container-toolkit/package.nix   | 51 ++-----------------
 .../nv/nvidia-container-toolkit/packages.nix  |  8 ---
 3 files changed, 8 insertions(+), 57 deletions(-)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 098dfa5829b4..cdcbdee6210e 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -256,7 +256,11 @@ in
         live-restore = mkDefault cfg.liveRestore;
         runtimes = mkIf cfg.enableNvidia {
           nvidia = {
-            path = "${pkgs.nvidia-docker}/bin/nvidia-container-runtime";
+            # Use the legacy nvidia-container-runtime wrapper to allow
+            # the `--runtime=nvidia` approach to expose
+            # GPU's. Starting with Docker > 25, CDI can be used
+            # instead, removing the need for runtime wrappers.
+            path = lib.getExe' pkgs.nvidia-docker "nvidia-container-runtime.legacy";
           };
         };
       };
diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
index 85968548aae4..4fa5177d2542 100644
--- a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
+++ b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
@@ -3,10 +3,7 @@
 , fetchFromGitLab
 , makeWrapper
 , buildGoModule
-, linkFarm
-, writeShellScript
 , formats
-, containerRuntimePath ? null
 , configTemplate ? null
 , configTemplatePath ? null
 , libnvidia-container
@@ -17,20 +14,6 @@ assert configTemplate != null -> (lib.isAttrs configTemplate && configTemplatePa
 assert configTemplatePath != null -> (lib.isStringLike configTemplatePath && configTemplate == null);
 
 let
-  isolatedContainerRuntimePath = linkFarm "isolated_container_runtime_path" [
-    {
-      name = "runc";
-      path = containerRuntimePath;
-    }
-  ];
-  warnIfXdgConfigHomeIsSet = writeShellScript "warn_if_xdg_config_home_is_set" ''
-    set -eo pipefail
-
-    if [ -n "$XDG_CONFIG_HOME" ]; then
-      echo >&2 "$(tput setaf 3)warning: \$XDG_CONFIG_HOME=$XDG_CONFIG_HOME$(tput sgr 0)"
-    fi
-  '';
-
   configToml = if configTemplatePath != null then configTemplatePath else (formats.toml { }).generate "config.toml" configTemplate;
 
   # From https://gitlab.com/nvidia/container-toolkit/container-toolkit/-/blob/03cbf9c6cd26c75afef8a2dd68e0306aace80401/Makefile#L54
@@ -93,14 +76,6 @@ buildGoModule rec {
     makeWrapper
   ];
 
-  preConfigure = lib.optionalString (containerRuntimePath != null) ''
-    # Ensure the runc symlink isn't broken:
-    if ! readlink --quiet --canonicalize-existing "${isolatedContainerRuntimePath}/runc" ; then
-      echo "${isolatedContainerRuntimePath}/runc: broken symlink" >&2
-      exit 1
-    fi
-  '';
-
   checkFlags =
     let
       skippedTests = [
@@ -112,38 +87,18 @@ buildGoModule rec {
     [ "-skip" "${builtins.concatStringsSep "|" skippedTests}" ];
 
   postInstall = ''
-    mkdir -p $tools/bin
-    mv $out/bin/{containerd,crio,docker,nvidia-toolkit,toolkit} -t $tools/bin
-
     wrapProgram $out/bin/nvidia-container-runtime-hook \
       --prefix PATH : ${libnvidia-container}/bin
+
+    mkdir -p $tools/bin
+    mv $out/bin/{containerd,crio,docker,nvidia-toolkit,toolkit} $tools/bin
   '' + lib.optionalString (configTemplate != null || configTemplatePath != null) ''
     mkdir -p $out/etc/nvidia-container-runtime
 
-    # nvidia-container-runtime invokes docker-runc or runc if that isn't
-    # available on PATH.
-    #
-    # Also set XDG_CONFIG_HOME if it isn't already to allow overriding
-    # configuration. This in turn allows users to have the nvidia container
-    # runtime enabled for any number of higher level runtimes like docker and
-    # podman, i.e., there's no need to have mutually exclusivity on what high
-    # level runtime can enable the nvidia runtime because each high level
-    # runtime has its own config.toml file.
-    wrapProgram $out/bin/nvidia-container-runtime \
-      --run "${warnIfXdgConfigHomeIsSet}" \
-      --prefix PATH : ${isolatedContainerRuntimePath}:${libnvidia-container}/bin \
-      --set-default XDG_CONFIG_HOME $out/etc
-
     cp ${configToml} $out/etc/nvidia-container-runtime/config.toml
 
     substituteInPlace $out/etc/nvidia-container-runtime/config.toml \
       --subst-var-by glibcbin ${lib.getBin glibc}
-
-    # See: https://gitlab.com/nvidia/container-toolkit/container-toolkit/-/blob/03cbf9c6cd26c75afef8a2dd68e0306aace80401/packaging/debian/nvidia-container-toolkit.postinst#L12
-    ln -s $out/bin/nvidia-container-runtime-hook $out/bin/nvidia-container-toolkit
-
-    wrapProgram $out/bin/nvidia-container-toolkit \
-      --add-flags "-config ${placeholder "out"}/etc/nvidia-container-runtime/config.toml"
   '';
 
   meta = with lib; {
diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/packages.nix b/pkgs/by-name/nv/nvidia-container-toolkit/packages.nix
index c78b6b1c2834..ad69e9dcd391 100644
--- a/pkgs/by-name/nv/nvidia-container-toolkit/packages.nix
+++ b/pkgs/by-name/nv/nvidia-container-toolkit/packages.nix
@@ -1,9 +1,6 @@
 {
   lib,
   newScope,
-  docker,
-  libnvidia-container,
-  runc,
   symlinkJoin,
 }:
 
@@ -30,7 +27,6 @@ lib.makeScope newScope (
       };
     };
     nvidia-container-toolkit-docker = self.callPackage ./package.nix {
-      containerRuntimePath = "${docker}/libexec/docker/docker";
       configTemplate = self.dockerConfig;
     };
 
@@ -51,15 +47,12 @@ lib.makeScope newScope (
       };
     };
     nvidia-container-toolkit-podman = self.nvidia-container-toolkit-docker.override {
-      containerRuntimePath = lib.getExe runc;
-
       configTemplate = self.podmanConfig;
     };
 
     nvidia-docker = symlinkJoin {
       name = "nvidia-docker";
       paths = [
-        libnvidia-container
         self.nvidia-docker-unwrapped
         self.nvidia-container-toolkit-docker
       ];
@@ -71,7 +64,6 @@ lib.makeScope newScope (
     nvidia-podman = symlinkJoin {
       name = "nvidia-podman";
       paths = [
-        libnvidia-container
         self.nvidia-container-toolkit-podman
       ];
       inherit (self.nvidia-container-toolkit-podman) meta;
