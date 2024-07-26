From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nvidia-container-toolkit: do not shadow docker executable
Date: Fri, 26 Jul 2024 15:25:35 +0000
Message-ID: <330197.patch.197129bdeda5@nixpkgs.nixlore.dev>
In-Reply-To: <330197@nixpkgs.nixlore.dev>
References: <330197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330197/commits/197129bdeda55762442842daf14115bd3840f75a
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this time, the nvidia-container-toolkit derivation installs a
docker executable that shadows the main one, and that is not thought
to forward commands to the original docker command, causing issues to
users when the `nvidia-container-toolkit` is in scope and they try to
call to `docker`.
---
 pkgs/by-name/nv/nvidia-container-toolkit/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
index bffa785c7c20..89825e61ace7 100644
--- a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
+++ b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
@@ -56,6 +56,12 @@ buildGoModule rec {
     ./0001-Add-dlopen-discoverer.patch
   ];
 
+  subPackages = [
+    "cmd/nvidia-ctk"
+    "cmd/nvidia-container-runtime"
+    "cmd/nvidia-container-runtime-hook"
+  ];
+
   postPatch = ''
     # Replace the default hookDefaultFilePath to the $out path and override
     # default ldconfig locations to the one in nixpkgs.
