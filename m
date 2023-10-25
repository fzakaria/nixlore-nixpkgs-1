From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cairo: fix cross
Date: Wed, 25 Oct 2023 19:58:27 +0000
Message-ID: <263423.patch.729fb27ee8da@nixpkgs.nixlore.dev>
In-Reply-To: <263423@nixpkgs.nixlore.dev>
References: <263423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263423/commits/729fb27ee8daa93bd1281e69fa1fc7e070e1dbc8
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I accidentally left this commented out when I did the cairo update
that switched the build system to Meson.

Fixes: 2c0a4f46b95c ("cairo: 1.16.0 -> 1.18.0")
---
 pkgs/development/libraries/cairo/default.nix | 24 ++++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
index b0ecf94e84fd..017b4cf46a79 100644
--- a/pkgs/development/libraries/cairo/default.nix
+++ b/pkgs/development/libraries/cairo/default.nix
@@ -60,18 +60,18 @@ in {
     (lib.mesonEnable "tests" finalAttrs.doCheck)
     (lib.mesonEnable "xlib" x11Support)
     (lib.mesonEnable "xcb" xcbSupport)
-  # ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-  #   "--cross-file=${builtins.toFile "cross-file.conf" ''
-  #     [properties]
-  #     ipc_rmid_deferred_release = ${
-  #       {
-  #         linux = "true";
-  #         freebsd = "true";
-  #         netbsd = "false";
-  #       }.${stdenv.hostPlatform.parsed.kernel.name} or
-  #         throw "Unknown value for ipc_rmid_deferred_release"
-  #     }
-  #   ''}"
+  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "--cross-file=${builtins.toFile "cross-file.conf" ''
+      [properties]
+      ipc_rmid_deferred_release = ${
+        {
+          linux = "true";
+          freebsd = "true";
+          netbsd = "false";
+        }.${stdenv.hostPlatform.parsed.kernel.name} or
+          (throw "Unknown value for ipc_rmid_deferred_release")
+      }
+    ''}"
   ];
 
   preConfigure = ''
