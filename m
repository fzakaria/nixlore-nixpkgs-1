From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] duckdb: specify duckdb non-standard cmake install paths
Date: Tue, 11 Jun 2024 09:40:32 +0000
Message-ID: <319030.patch.731b0a6266e9@nixpkgs.nixlore.dev>
In-Reply-To: <319030@nixpkgs.nixlore.dev>
References: <319030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319030/commits/731b0a6266e974e65641a4b2eb7da558e6fa3a8c
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

duckdb uses non-standard cmake variables to specify where to install the
artifacts so specify them in the derivation. this fixes the paths in the
generated $dev/lib/cmake/*.cmake files to point to $lib rather than
$out.
---
 pkgs/by-name/du/duckdb/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index b98e35f355b9..274889b73996 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -47,14 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preConfigure = ''
+    cmakeFlagsArray+=( "-DINSTALL_BIN_DIR=$out/bin" )
+    cmakeFlagsArray+=( "-DINSTALL_INCLUDE_DIR=$dev/include" )
+    cmakeFlagsArray+=( "-DINSTALL_LIB_DIR=$lib/lib" )
     cmakeFlagsArray+=( "-DOVERRIDE_GIT_DESCRIBE=v${finalAttrs.version}-0-g$(< .git/HEAD)" )
   '';
 
-  postInstall = ''
-    mkdir -p $lib
-    mv $out/lib $lib
-  '';
-
   doInstallCheck = true;
 
   installCheckPhase =
