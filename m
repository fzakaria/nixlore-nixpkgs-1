From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] defold: refactor xorg prefixes
Date: Mon, 17 Mar 2025 22:55:55 +0000
Message-ID: <390803.patch.452940b6da09@nixpkgs.nixlore.dev>
In-Reply-To: <390803@nixpkgs.nixlore.dev>
References: <390803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390803/commits/452940b6da09a0c68a3b42ebe8c043443b17396c
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defold/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
index d09e66959c98..45761c9ae18e 100644
--- a/pkgs/by-name/de/defold/package.nix
+++ b/pkgs/by-name/de/defold/package.nix
@@ -46,12 +46,14 @@ buildFHSEnv {
       libGL
       libGLU
       openal
-      xorg.libX11
-      xorg.libXext
-      xorg.libXi
-      xorg.libXrender
-      xorg.libXtst
-      xorg.libXxf86vm
+    ])
+    ++ (with pkgs.xorg; [
+      libX11
+      libXext
+      libXi
+      libXrender
+      libXtst
+      libXxf86vm
     ]);
 
   nativeBuildInputs = [
