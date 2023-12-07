From: "Anil Anar" <anilanar@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: add libGL.so.1 and libEGL.so.1 to vscode
Date: Thu, 07 Dec 2023 22:23:00 +0000
Message-ID: <272780.patch.7741ea72ac2f@nixpkgs.nixlore.dev>
In-Reply-To: <272780@nixpkgs.nixlore.dev>
References: <272780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272780/commits/7741ea72ac2f9687ec3e7e1702f06a9273661446
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes gpu acceleration for X and Wayland.

(cherry picked from commit fdb1afed1942720b53c479cc2a97aa317b6d00ef)
---
 pkgs/applications/editors/vscode/generic.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 693ffb4e9441..5000393913c1 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -247,7 +247,11 @@ in
   );
 
   postFixup = lib.optionalString stdenv.isLinux ''
-    patchelf --add-needed ${libglvnd}/lib/libGLESv2.so.2 $out/lib/vscode/${executableName}
+    patchelf \
+      --add-needed ${libglvnd}/lib/libGLESv2.so.2 \
+      --add-needed ${libglvnd}/lib/libGL.so.1 \
+      --add-needed ${libglvnd}/lib/libEGL.so.1 \
+      $out/lib/vscode/${executableName}
   '';
 
   inherit meta;
