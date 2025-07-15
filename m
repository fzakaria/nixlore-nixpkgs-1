From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {d,x}avs2: fix build on non-x86
Date: Tue, 15 Jul 2025 18:08:52 +0000
Message-ID: <425520.patch.8d3571269836@nixpkgs.nixlore.dev>
In-Reply-To: <425520@nixpkgs.nixlore.dev>
References: <425520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425520/commits/8d357126983656710b7ab330a9886e17d53928ed
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davs2/package.nix | 21 +++++++++++----------
 pkgs/by-name/xa/xavs2/package.nix | 21 +++++++++++----------
 2 files changed, 22 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/da/davs2/package.nix b/pkgs/by-name/da/davs2/package.nix
index 5c28a0f05b93..d9d0405b70fc 100644
--- a/pkgs/by-name/da/davs2/package.nix
+++ b/pkgs/by-name/da/davs2/package.nix
@@ -23,16 +23,17 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "date" 'date -ud "@$SOURCE_DATE_EPOCH"'
   '';
 
-  preConfigure =
-    ''
-      # Generate version.h
-      ./version.sh
-      cd build/linux
-    ''
-    + lib.optionalString stdenv.hostPlatform.isx86 ''
-      # `AS' is set to the binutils assembler, but we need nasm
-      unset AS
-    '';
+  preConfigure = ''
+    # Generate version.h
+    ./version.sh
+    cd build/linux
+
+    # We need to explicitly set AS to nasm on x86, because the assembly code uses NASM-isms,
+    # and to empty string on all other platforms, because the build system erroneously assumes
+    # that assembly code exists for non-x86 platforms, and will not attempt to build it
+    # if AS is explicitly set to empty.
+    export AS=${if stdenv.hostPlatform.isx86 then "nasm" else ""}
+  '';
 
   configureFlags =
     [ "--cross-prefix=${stdenv.cc.targetPrefix}" ]
diff --git a/pkgs/by-name/xa/xavs2/package.nix b/pkgs/by-name/xa/xavs2/package.nix
index 594e43a59aec..da978b4a4213 100644
--- a/pkgs/by-name/xa/xavs2/package.nix
+++ b/pkgs/by-name/xa/xavs2/package.nix
@@ -32,16 +32,17 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "date" 'date -ud "@$SOURCE_DATE_EPOCH"'
   '';
 
-  preConfigure =
-    ''
-      # Generate version.h
-      ./version.sh
-      cd build/linux
-    ''
-    + lib.optionalString stdenv.hostPlatform.isx86 ''
-      # `AS' is set to the binutils assembler, but we need nasm
-      unset AS
-    '';
+  preConfigure = ''
+    # Generate version.h
+    ./version.sh
+    cd build/linux
+
+    # We need to explicitly set AS to nasm on x86, because the assembly code uses NASM-isms,
+    # and to empty string on all other platforms, because the build system erroneously assumes
+    # that assembly code exists for non-x86 platforms, and will not attempt to build it
+    # if AS is explicitly set to empty.
+    export AS=${if stdenv.hostPlatform.isx86 then "nasm" else ""}
+  '';
 
   configureFlags =
     [ "--cross-prefix=${stdenv.cc.targetPrefix}" ]
