From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] WIP
Date: Fri, 26 Jul 2024 15:25:37 +0000
Message-ID: <330197.patch.c5f03a0c8f53@nixpkgs.nixlore.dev>
In-Reply-To: <330197@nixpkgs.nixlore.dev>
References: <330197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330197/commits/c5f03a0c8f53548522dadd44d90e6472b1d89a87
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvidia-container-toolkit/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
index 89825e61ace7..77522a4cd43e 100644
--- a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
+++ b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
@@ -59,6 +59,7 @@ buildGoModule rec {
   subPackages = [
     "cmd/nvidia-ctk"
     "cmd/nvidia-container-runtime"
+    "cmd/nvidia-container-runtime.legacy"
     "cmd/nvidia-container-runtime-hook"
   ];
 
@@ -127,10 +128,10 @@ buildGoModule rec {
     # podman, i.e., there's no need to have mutually exclusivity on what high
     # level runtime can enable the nvidia runtime because each high level
     # runtime has its own config.toml file.
-    wrapProgram $out/bin/nvidia-container-runtime \
-      --run "${warnIfXdgConfigHomeIsSet}" \
-      --prefix PATH : ${isolatedContainerRuntimePath}:${libnvidia-container}/bin \
-      --set-default XDG_CONFIG_HOME $out/etc
+    # wrapProgram $out/bin/nvidia-container-runtime.legacy \
+    #   --run "${warnIfXdgConfigHomeIsSet}" \
+    #   --prefix PATH : ${isolatedContainerRuntimePath}:${libnvidia-container}/bin \
+    #   --set-default XDG_CONFIG_HOME $out/etc
 
     cp ${configToml} $out/etc/nvidia-container-runtime/config.toml
 
@@ -140,7 +141,7 @@ buildGoModule rec {
     # See: https://gitlab.com/nvidia/container-toolkit/container-toolkit/-/blob/03cbf9c6cd26c75afef8a2dd68e0306aace80401/packaging/debian/nvidia-container-toolkit.postinst#L12
     ln -s $out/bin/nvidia-container-runtime-hook $out/bin/nvidia-container-toolkit
 
-    wrapProgram $out/bin/nvidia-container-toolkit \
+    wrapProgram $out/bin/nvidia-ctk \
       --add-flags "-config ${placeholder "out"}/etc/nvidia-container-runtime/config.toml"
   '';
 
