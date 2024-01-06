From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] nvidia-container-toolkit: 1.9.0 -> 1.14.3
Date: Sat, 06 Jan 2024 21:32:23 +0000
Message-ID: <279235.patch.58d6c7d78fd1@nixpkgs.nixlore.dev>
In-Reply-To: <279235@nixpkgs.nixlore.dev>
References: <279235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279235/commits/58d6c7d78fd10e75bdfc4604020702ca7241ffd8
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also make configTemplate optional
---
 .../nvidia-container-toolkit/default.nix      | 48 ++++++++++---------
 .../nvidia-container-toolkit/packages.nix     |  5 ++
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 31 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
index 71fc18f0b327..1db5ba97f56c 100644
--- a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
+++ b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
@@ -6,7 +6,7 @@
 , linkFarm
 , writeShellScript
 , containerRuntimePath
-, configTemplate
+, configTemplate ? null
 , libnvidia-container
 }:
 let
@@ -25,22 +25,25 @@ let
   '';
 in
 buildGoModule rec {
-  pname = "container-toolkit/container-toolkit";
-  version = "1.9.0";
+  pname = "container-toolkit";
+  version = "1.14.3";
 
   src = fetchFromGitLab {
     owner = "nvidia";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-b4mybNB5FqizFTraByHk5SCsNO66JaISj18nLgLN7IA=";
+    hash = "sha256-i2OWqP9HCccSEAlDlONTlwZOBV15uQFeLT5jEQTceyg=";
   };
 
   vendorHash = null;
 
+  inherit configTemplate;
   postPatch = ''
-    # replace the default hookDefaultFilePath to the $out path
-    substituteInPlace cmd/nvidia-container-runtime/main.go \
-      --replace '/usr/bin/nvidia-container-runtime-hook' '${placeholder "out"}/bin/nvidia-container-runtime-hook'
+    # Patch nvidiaCTKDefaultFilePath, nvidiaContainerRuntimeHookDefaultPath, etc
+    substituteInPlace internal/config/config.go pkg/nvcdi/lib.go \
+      --replace \
+        "/usr/bin" \
+        "$out/bin"
   '';
 
   ldflags = [ "-s" "-w" ];
@@ -66,7 +69,13 @@ buildGoModule rec {
     [ "-skip" "${builtins.concatStringsSep "|" skippedTests}" ];
 
   postInstall = ''
-    mkdir -p $out/etc/nvidia-container-runtime
+    if [[ -n "$configTemplate" ]] ; then
+      mkdir -p $out/etc/nvidia-container-runtime
+      cp "$configTemplate" $out/etc/nvidia-container-runtime/config.toml
+
+      substituteInPlace $out/etc/nvidia-container-runtime/config.toml \
+        --subst-var-by glibcbin ${lib.getBin glibc}
+    fi
 
     # nvidia-container-runtime invokes docker-runc or runc if that isn't
     # available on PATH.
@@ -77,20 +86,15 @@ buildGoModule rec {
     # podman, i.e., there's no need to have mutually exclusivity on what high
     # level runtime can enable the nvidia runtime because each high level
     # runtime has its own config.toml file.
-    wrapProgram $out/bin/nvidia-container-runtime \
-      --run "${warnIfXdgConfigHomeIsSet}" \
-      --prefix PATH : ${isolatedContainerRuntimePath}:${libnvidia-container}/bin \
-      --set-default XDG_CONFIG_HOME $out/etc
-
-    cp ${configTemplate} $out/etc/nvidia-container-runtime/config.toml
-
-    substituteInPlace $out/etc/nvidia-container-runtime/config.toml \
-      --subst-var-by glibcbin ${lib.getBin glibc}
-
-    ln -s $out/bin/nvidia-container-{toolkit,runtime-hook}
-
-    wrapProgram $out/bin/nvidia-container-toolkit \
-      --add-flags "-config ${placeholder "out"}/etc/nvidia-container-runtime/config.toml"
+    declare -a wrapRuncFlags
+    wrapRuncFlags+=(
+      --run "${warnIfXdgConfigHomeIsSet}"
+      --prefix PATH : ${isolatedContainerRuntimePath}:${libnvidia-container}/bin
+    )
+    if [[ -d "$out/etc" ]] ; then
+      wrapRuncFlags+=( --set-default XDG_CONFIG_HOME "$out/etc" )
+    fi
+    wrapProgram $out/bin/nvidia-container-runtime "''${wrapRuncFlags[@]}"
   '';
 
   meta = with lib; {
diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/packages.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/packages.nix
index d525cc78acfc..ebc4c1c4e8c7 100644
--- a/pkgs/applications/virtualization/nvidia-container-toolkit/packages.nix
+++ b/pkgs/applications/virtualization/nvidia-container-toolkit/packages.nix
@@ -12,6 +12,11 @@ lib.makeScope newScope (
 
     nvidia-container-toolkit = self.callPackage ./. {
       containerRuntimePath = "${docker}/libexec/docker/docker";
+    };
+
+    # Keeping around for compatibility.
+    # Setting the default `config.toml` is no longer necessary.
+    nvidia-container-toolkit-docker = self.nvidia-container-toolkit.override {
       configTemplate = ../nvidia-docker/config.toml;
     };
     nvidia-container-toolkit-podman = self.nvidia-container-toolkit.override {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d3508f8ffac..cc733a077702 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24203,7 +24203,6 @@ with pkgs;
       { };
   inherit (nvidiaCtkPackages)
     nvidia-container-toolkit
-    nvidia-container-toolkit-podman
     nvidia-docker
     nvidia-podman
     ;
