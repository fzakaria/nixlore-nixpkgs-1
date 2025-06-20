From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] namecoind: 28.0 -> 29.0
Date: Fri, 20 Jun 2025 13:54:02 +0000
Message-ID: <418450.patch.e6f92b66683b@nixpkgs.nixlore.dev>
In-Reply-To: <418450@nixpkgs.nixlore.dev>
References: <418450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418450/commits/e6f92b66683bc8f4cb96cdbdb3e0a05673fd2bfc
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/namecoind/package.nix | 43 ++++++++++++++++-----------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/na/namecoind/package.nix b/pkgs/by-name/na/namecoind/package.nix
index f6bbad0dfb49..1cbd22eb191b 100644
--- a/pkgs/by-name/na/namecoind/package.nix
+++ b/pkgs/by-name/na/namecoind/package.nix
@@ -5,37 +5,34 @@
   python3,
   boost,
   libevent,
-  autoreconfHook,
+  cmake,
   db4,
-  miniupnpc,
   sqlite,
+  libsystemtap,
   pkg-config,
-  util-linux,
-  hexdump,
   zeromq,
   zlib,
   darwin,
   withWallet ? true,
+  enableTracing ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isStatic,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "namecoind";
-  version = "28.0";
+  version = "29.0";
 
   src = fetchFromGitHub {
     owner = "namecoin";
     repo = "namecoin-core";
-    tag = "nc${version}";
-    hash = "sha256-r6rVgPrKz7nZ07oXw7KmVhGF4jVn6L+R9YHded+3E9k=";
+    tag = "nc${finalAttrs.version}";
+    hash = "sha256-cdu1at3nM8RpCmYXd3jnF3V+gyzHxp30ZXy/Inr5Sno=";
   };
 
   nativeBuildInputs =
     [
-      autoreconfHook
+      cmake
       pkg-config
     ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ util-linux ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ hexdump ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
       darwin.autoSignDarwinBinariesHook
     ];
@@ -45,26 +42,36 @@ stdenv.mkDerivation rec {
       boost
       libevent
       db4
-      miniupnpc
       zeromq
       zlib
     ]
+    ++ lib.optionals enableTracing [ libsystemtap ]
     ++ lib.optionals withWallet [ sqlite ]
     # building with db48 (for legacy descriptor wallet support) is broken on Darwin
     ++ lib.optionals (withWallet && !stdenv.hostPlatform.isDarwin) [ db4 ];
 
   enableParallelBuilding = true;
 
-  configureFlags =
+  cmakeFlags =
     [
-      "--with-boost-libdir=${boost.out}/lib"
-      "--disable-bench"
-      "--disable-gui-tests"
+      (lib.cmakeBool "BUILD_BENCH" false)
+      (lib.cmakeBool "WITH_ZMQ" true)
+      # building with db48 (for legacy wallet support) is broken on Darwin
+      (lib.cmakeBool "WITH_BDB" (withWallet && !stdenv.hostPlatform.isDarwin))
+      (lib.cmakeBool "WITH_USDT" (stdenv.hostPlatform.isLinux))
+    ]
+    ++ lib.optionals (!finalAttrs.doCheck) [
+      (lib.cmakeBool "BUILD_GUI_TESTS" false)
     ]
     ++ lib.optionals (!withWallet) [
-      "--disable-wallet"
+
+      (lib.cmakeBool "ENABLE_WALLET" false)
     ];
 
+  NIX_LDFLAGS = lib.optionals (
+    stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic
+  ) "-levent_core";
+
   nativeCheckInputs = [ python3 ];
 
   doCheck = true;
@@ -78,4 +85,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = platforms.linux;
   };
-}
+})
