From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dart.fvp: use FindMDK.cmake
Date: Thu, 05 Dec 2024 18:43:15 +0000
Message-ID: <362163.patch.f6a5be36f3b0@nixpkgs.nixlore.dev>
In-Reply-To: <362163@nixpkgs.nixlore.dev>
References: <362163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362163/commits/f6a5be36f3b040e6ee05352963779d590fd8c011
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/fvp/default.nix     | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix b/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
index 4393d9825d4d..4c5c13d12f11 100644
--- a/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
@@ -10,11 +10,17 @@ stdenv.mkDerivation rec {
   inherit version src;
   inherit (src) passthru;
 
+  postPatch = ''
+    sed -i 's|.*libc++.so.1.*|${mdk-sdk}/lib/libc++.so.1|' ./linux/CMakeLists.txt
+    substituteInPlace ./linux/CMakeLists.txt \
+      --replace-fail "fvp_setup_deps()" "include(${mdk-sdk}/lib/cmake/FindMDK.cmake)"
+  '';
+
   installPhase = ''
     runHook preInstall
-    mkdir $out
-    tar -xf ${mdk-sdk.src} -C ./linux
-    cp -r ./* $out/
+
+    cp -r . $out
+
     runHook postInstall
   '';
 }
