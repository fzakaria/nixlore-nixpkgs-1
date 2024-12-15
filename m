From: "migsej" <vincentkbonne@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odin: refactor
Date: Sun, 15 Dec 2024 12:47:35 +0000
Message-ID: <365355.patch.ae8fefd9f12f@nixpkgs.nixlore.dev>
In-Reply-To: <365355@nixpkgs.nixlore.dev>
References: <365355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365355/commits/ae8fefd9f12f908840db429c8157166c270d3c1d
X-GitHub-Login: Migsej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compile vendor libraries.
---
 pkgs/by-name/od/odin/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index e7407cfc651c..6aa3f7ed1606 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -74,6 +74,10 @@ stdenv.mkDerivation {
       } \
       --set-default ODIN_ROOT $out/share
 
+    make -C "$out/share/vendor/cgltf/src/"
+    make -C "$out/share/vendor/stb/src/"
+    make -C "$out/share/vendor/miniaudio/src/"
+
     runHook postInstall
   '';
 
