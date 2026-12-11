From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] freedv: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:20:49 +0000
Message-ID: <601005.patch.1079d11bf575@nixpkgs.nixlore.dev>
In-Reply-To: <601005@nixpkgs.nixlore.dev>
References: <601005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601005/commits/1079d11bf5750d32319c0e51dea1761372fe8707
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freedv/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
index dc95f7c1e2f4..c45ae8ece971 100644
--- a/pkgs/by-name/fr/freedv/package.nix
+++ b/pkgs/by-name/fr/freedv/package.nix
@@ -121,6 +121,9 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "/codesign/d;/hdiutil/d" src/CMakeLists.txt
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoconf
     automake
@@ -172,6 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_STATIC_DEPS" false)
     (lib.cmakeBool "UNITTEST" true)
     (lib.cmakeBool "USE_NATIVE_AUDIO" (with stdenv.hostPlatform; isLinux || isDarwin))
+    (lib.cmakeFeature "wxWidgets_CONFIG_EXECUTABLE" "${lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"}")
   ];
 
   env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
