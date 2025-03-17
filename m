From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxkbcommon: 1.7.0 -> 1.8.1
Date: Mon, 17 Mar 2025 22:55:57 +0000
Message-ID: <390804.patch.838c851126eb@nixpkgs.nixlore.dev>
In-Reply-To: <390804@nixpkgs.nixlore.dev>
References: <390804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390804/commits/838c851126ebdff865dfaa8206accfcbc81b90d8
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://lists.freedesktop.org/archives/wayland-devel/2025-February/043969.html
- https://lists.freedesktop.org/archives/wayland-devel/2025-March/044021.html
---
 pkgs/by-name/li/libxkbcommon_8/disable-x11com.patch |  2 +-
 pkgs/by-name/li/libxkbcommon_8/package.nix          | 12 +++++++-----
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libxkbcommon_8/disable-x11com.patch b/pkgs/by-name/li/libxkbcommon_8/disable-x11com.patch
index fb5c8458b5dd..b962ade00a4e 100644
--- a/pkgs/by-name/li/libxkbcommon_8/disable-x11com.patch
+++ b/pkgs/by-name/li/libxkbcommon_8/disable-x11com.patch
@@ -8,7 +8,7 @@ test fails.
      )
 -    test(
 -        'x11comp',
--        executable('test-x11comp', 'test/x11comp.c', dependencies: x11_test_dep),
+-        executable('test-x11comp', 'test/x11comp.c', dependencies: x11_xvfb_test_dep),
 -        env: test_env,
 -        is_parallel : false,
 -    )
diff --git a/pkgs/by-name/li/libxkbcommon_8/package.nix b/pkgs/by-name/li/libxkbcommon_8/package.nix
index 88e3830d150c..53cb92844de2 100644
--- a/pkgs/by-name/li/libxkbcommon_8/package.nix
+++ b/pkgs/by-name/li/libxkbcommon_8/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   meson,
   ninja,
   pkg-config,
@@ -24,11 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxkbcommon";
-  version = "1.7.0";
+  version = "1.8.1";
 
-  src = fetchurl {
-    url = with finalAttrs; "https://xkbcommon.org/download/${pname}-${version}.tar.xz";
-    hash = "sha256-ZXgvChCktFWvnGuqtwQOL1N1IMqi7CCSgFzf02hjskc=";
+  src = fetchFromGitHub {
+    owner = "xkbcommon";
+    repo = "libxkbcommon";
+    tag = "xkbcommon-${finalAttrs.version}";
+    hash = "sha256-MnegPisAtev69pNV6cR4a/oLIQhijG2e6ed6mpKr5js=";
   };
 
   patches = [
