From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb: restore GSSAPI authentication plugins
Date: Fri, 11 Dec 2026 09:59:55 +0000
Message-ID: <600720.patch.7a185fe761a6@nixpkgs.nixlore.dev>
In-Reply-To: <600720@nixpkgs.nixlore.dev>
References: <600720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600720/commits/7a185fe761a64588a247beb3c70aea267dd97012
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 44f3ff5242d3 enabled strictDeps, FindGSSAPI.cmake no longer finds
krb5-config on PATH, and auth_gssapi.so and auth_gssapi_client.so are
missing from the output on Linux.  Set GSSAPI_LIBS from pkg-config and
GSSAPI_FLAVOR, which FindGSSAPI.cmake uses instead of running
krb5-config.
---
 pkgs/servers/sql/mariadb/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index f3837cb54eed..ba6c47479c62 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -190,6 +190,12 @@ let
           "-DCMAKE_CROSSCOMPILING_EMULATOR=${stdenv.hostPlatform.emulator buildPackages}"
         ];
 
+        # FindGSSAPI.cmake gets these from krb5-config, which it cannot find under strictDeps and
+        # cannot run when cross compiling.  It skips krb5-config when they are set.
+        preConfigure = lib.optionalString stdenv.hostPlatform.isLinux ''
+          appendToVar cmakeFlags "-DGSSAPI_FLAVOR=MIT" "-DGSSAPI_LIBS=$($PKG_CONFIG --libs krb5-gssapi krb5)"
+        '';
+
         postInstall = lib.optionalString (!withEmbedded) ''
           # Remove Development components. Need to use libmysqlclient.
           rm "$out"/lib/mysql/plugin/daemon_example.ini
@@ -371,9 +377,11 @@ let
             "-DWITHOUT_PLUGIN_S3=1"
           ];
 
-        preConfigure = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-          patchShebangs scripts/mytop.sh
-        '';
+        preConfigure =
+          common'.preConfigure
+          + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+            patchShebangs scripts/mytop.sh
+          '';
 
         postInstall =
           common'.postInstall
