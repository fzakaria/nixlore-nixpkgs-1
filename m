From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: fix darwin eval with bad platforms
Date: Sun, 08 Dec 2024 23:50:37 +0000
Message-ID: <363408.patch.bc659ea35967@nixpkgs.nixlore.dev>
In-Reply-To: <363408@nixpkgs.nixlore.dev>
References: <363408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363408/commits/bc659ea35967a9438550d5ed8423c73914c8fc94
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes eval of dri-pkgconfig-stub (fa8d4bd3d572713fc4323c8709fcadfa9b91fef8)
---
 pkgs/development/libraries/mesa/darwin.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/darwin.nix b/pkgs/development/libraries/mesa/darwin.nix
index cc3c6d0423e7..13d59b0fdf88 100644
--- a/pkgs/development/libraries/mesa/darwin.nix
+++ b/pkgs/development/libraries/mesa/darwin.nix
@@ -59,6 +59,11 @@ in stdenv.mkDerivation {
     (lib.mesonEnable "llvm" true)
   ];
 
-  # Don't need this on Darwin.
-  passthru.llvmpipeHook = null;
+  passthru = {
+    # needed to pass evaluation of bad platforms
+    driverLink = throw "driverLink not supported on darwin";
+    # Don't need this on Darwin.
+    llvmpipeHook = null;
+  };
+
 }
