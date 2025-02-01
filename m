From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql-shell-innovation: fix build on Linux
Date: Sat, 01 Feb 2025 02:54:21 +0000
Message-ID: <378425.patch.af8d3a48cd2e@nixpkgs.nixlore.dev>
In-Reply-To: <378425@nixpkgs.nixlore.dev>
References: <378425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378425/commits/af8d3a48cd2e71f588bc60e68ad5ea7c3fceb695
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mysql-shell/innovation.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/mysql-shell/innovation.nix b/pkgs/development/tools/mysql-shell/innovation.nix
index 3ecb03539cb4..dcd4b9fc764d 100644
--- a/pkgs/development/tools/mysql-shell/innovation.nix
+++ b/pkgs/development/tools/mysql-shell/innovation.nix
@@ -114,6 +114,10 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals stdenv.hostPlatform.isLinux [ libtirpc ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.libutil ];
 
+  env = {
+    ${if stdenv.cc.isGNU then "NIX_CFLAGS_COMPILE" else null} = "-Wno-error=maybe-uninitialized";
+  };
+
   preConfigure = ''
     # Build MySQL
     echo "Building mysqlclient mysqlxclient"
@@ -145,6 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "New command line scriptable shell for MySQL";
     license = lib.licenses.gpl2;
     maintainers = with lib.maintainers; [ aaronjheng ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "mysqlsh";
   };
 })
