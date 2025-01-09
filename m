From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] virglrenderer: build on darwin
Date: Thu, 09 Jan 2025 17:02:42 +0000
Message-ID: <372430.patch.4c9f4acb2139@nixpkgs.nixlore.dev>
In-Reply-To: <372430@nixpkgs.nixlore.dev>
References: <372430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372430/commits/4c9f4acb2139464457c75c31fe942fa7d3202cda
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virglrenderer/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
index 79516f5ed487..cc23647d5fed 100644
--- a/pkgs/by-name/vi/virglrenderer/package.nix
+++ b/pkgs/by-name/vi/virglrenderer/package.nix
@@ -11,7 +11,7 @@
   libX11,
   libdrm,
   libgbm,
-  vaapiSupport ? true,
+  vaapiSupport ? !stdenv.hostPlatform.isDarwin,
   libva,
   gitUpdater,
 }:
@@ -27,13 +27,17 @@ stdenv.mkDerivation rec {
 
   separateDebugInfo = true;
 
-  buildInputs = [
-    libGLU
-    libepoxy
-    libX11
-    libdrm
-    libgbm
-  ] ++ lib.optionals vaapiSupport [ libva ];
+  buildInputs =
+    [
+      libGLU
+      libepoxy
+      libX11
+    ]
+    ++ lib.optionals vaapiSupport [ libva ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libdrm
+      libgbm
+    ];
 
   nativeBuildInputs = [
     meson
@@ -58,7 +62,7 @@ stdenv.mkDerivation rec {
     mainProgram = "virgl_test_server";
     homepage = "https://virgil3d.github.io/";
     license = licenses.mit;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = [ maintainers.xeji ];
   };
 }
