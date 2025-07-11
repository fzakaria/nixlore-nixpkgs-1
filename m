From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skopeo: fix cross compilaton
Date: Fri, 11 Jul 2025 07:56:03 +0000
Message-ID: <424254.patch.949ccb68e525@nixpkgs.nixlore.dev>
In-Reply-To: <424254@nixpkgs.nixlore.dev>
References: <424254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424254/commits/949ccb68e525af4e5e8c2cd4f27f2cb06fc190ee
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skopeo/package.nix | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sk/skopeo/package.nix b/pkgs/by-name/sk/skopeo/package.nix
index 335f6c5ae2c1..65098121e719 100644
--- a/pkgs/by-name/sk/skopeo/package.nix
+++ b/pkgs/by-name/sk/skopeo/package.nix
@@ -51,17 +51,28 @@ buildGoModule rec {
       btrfs-progs
     ];
 
-  buildPhase = ''
-    runHook preBuild
-    patchShebangs .
-    make bin/skopeo completions docs
-    runHook postBuild
-  '';
+  buildPhase =
+    ''
+      runHook preBuild
+      patchShebangs .
+      make bin/skopeo docs
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      make completions
+    ''
+    + ''
+      runHook postBuild
+    '';
 
   installPhase =
     ''
       runHook preInstall
-      PREFIX=${placeholder "out"} make install-binary install-completions install-docs
+      PREFIX=${placeholder "out"} make install-binary install-docs
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      PREFIX=${placeholder "out"} make install-completions
+    ''
+    + ''
       install ${passthru.policy}/default-policy.json -Dt $out/etc/containers
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
