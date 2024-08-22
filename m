From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nvidia-container-toolkit: do not shadow docker executable
Date: Thu, 22 Aug 2024 21:31:25 +0000
Message-ID: <336626.patch.1cd89ed3bd61@nixpkgs.nixlore.dev>
In-Reply-To: <336626@nixpkgs.nixlore.dev>
References: <336626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336626/commits/1cd89ed3bd61e9eb3ba4fd8ba2ac912e81044de0
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this time, the nvidia-container-toolkit derivation installs a
docker executable that shadows the main one, and that is not thought
to forward commands to the original docker command, causing issues to
users when the `nvidia-container-toolkit` is in scope and they try to
call to `docker`.

(cherry picked from commit df2df4c3a61bb110694e00cde38d871c7761bc08)
---
 pkgs/by-name/nv/nvidia-container-toolkit/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
index bffa785c7c20..85968548aae4 100644
--- a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
+++ b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
@@ -48,6 +48,8 @@ buildGoModule rec {
 
   };
 
+  outputs = [ "out" "tools" ];
+
   vendorHash = null;
 
   patches = [
@@ -109,7 +111,13 @@ buildGoModule rec {
     in
     [ "-skip" "${builtins.concatStringsSep "|" skippedTests}" ];
 
-  postInstall = lib.optionalString (containerRuntimePath != null) ''
+  postInstall = ''
+    mkdir -p $tools/bin
+    mv $out/bin/{containerd,crio,docker,nvidia-toolkit,toolkit} -t $tools/bin
+
+    wrapProgram $out/bin/nvidia-container-runtime-hook \
+      --prefix PATH : ${libnvidia-container}/bin
+  '' + lib.optionalString (configTemplate != null || configTemplatePath != null) ''
     mkdir -p $out/etc/nvidia-container-runtime
 
     # nvidia-container-runtime invokes docker-runc or runc if that isn't
