From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tenacity: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:14:25 +0000
Message-ID: <601304.patch.e75696027f1a@nixpkgs.nixlore.dev>
In-Reply-To: <601304@nixpkgs.nixlore.dev>
References: <601304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601304/commits/e75696027f1aba784b8ad23730c8c00558ef5619
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tenacity/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
index b871e9db42b9..a30e4199427d 100644
--- a/pkgs/by-name/te/tenacity/package.nix
+++ b/pkgs/by-name/te/tenacity/package.nix
@@ -122,6 +122,9 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -130,6 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
+    glib # Setup hook fills GSETTINGS_SCHEMAS_PATH for the wrapper
     makeWrapper
     linuxHeaders
   ];
@@ -181,6 +185,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Disabled by default on Linux but enabled on Darwin, so we disable it explicitly for all platforms,
     # as we provide dependencies from nixpkgs regardless of the target platform.
     "-DVCPKG=OFF"
+    # Path of wx-config, which strictDeps keeps off PATH
+    "-DwxWidgets_CONFIG_EXECUTABLE=${lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"}"
   ];
 
   meta = {
