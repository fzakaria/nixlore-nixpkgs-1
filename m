From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zerotierone: fix lto build on darwin
Date: Fri, 16 Aug 2024 07:46:35 +0000
Message-ID: <335051.patch.98493a5cca10@nixpkgs.nixlore.dev>
In-Reply-To: <335051@nixpkgs.nixlore.dev>
References: <335051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335051/commits/98493a5cca10e54671654b90a66006554d3b9d35
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...arwin-disable-link-time-optimization.patch | 32 -------------------
 pkgs/by-name/ze/zerotierone/package.nix       |  3 +-
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/ze/zerotierone/0001-darwin-disable-link-time-optimization.patch

diff --git a/pkgs/by-name/ze/zerotierone/0001-darwin-disable-link-time-optimization.patch b/pkgs/by-name/ze/zerotierone/0001-darwin-disable-link-time-optimization.patch
deleted file mode 100644
index 475655f94a56..000000000000
--- a/pkgs/by-name/ze/zerotierone/0001-darwin-disable-link-time-optimization.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From f71d88a15f537cbc5ea80ad2922c013553a5caab Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
-Date: Fri, 21 Jun 2024 14:43:03 +0200
-Subject: [PATCH 2/2] darwin: disable link-time optimization
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-It's not yet clear to me, but in our build we somehow mix objects with
-and without flto.
-
-Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
----
- make-mac.mk | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/make-mac.mk b/make-mac.mk
-index 7af200ad..b388c05a 100644
---- a/make-mac.mk
-+++ b/make-mac.mk
-@@ -84,7 +84,7 @@ ifeq ($(ZT_DEBUG),1)
- node/Salsa20.o node/SHA512.o node/C25519.o node/Poly1305.o: CFLAGS = -Wall -O2 -g $(INCLUDES) $(DEFS)
- else
- 	CFLAGS?=-Ofast -fstack-protector-strong
--	CFLAGS+=$(ARCH_FLAGS) -Wall -flto -fPIE -mmacosx-version-min=$(MACOS_VERSION_MIN) -DNDEBUG -Wno-unused-private-field $(INCLUDES) $(DEFS)
-+	CFLAGS+=$(ARCH_FLAGS) -Wall -fPIE -mmacosx-version-min=$(MACOS_VERSION_MIN) -DNDEBUG -Wno-unused-private-field $(INCLUDES) $(DEFS)
- 	STRIP=strip
- 	EXTRA_CARGO_FLAGS=--release
- 	RUST_VARIANT=release
--- 
-2.44.1
-
diff --git a/pkgs/by-name/ze/zerotierone/package.nix b/pkgs/by-name/ze/zerotierone/package.nix
index 899222478bed..7e3834de278c 100644
--- a/pkgs/by-name/ze/zerotierone/package.nix
+++ b/pkgs/by-name/ze/zerotierone/package.nix
@@ -35,7 +35,6 @@ in stdenv.mkDerivation {
       "rustfsm-0.1.0" = "sha256-AYMk31QuwB1R/yr1wNl9MSWL52ERJMtkR4aSPf2waWs=";
     };
   };
-  patches = [ ./0001-darwin-disable-link-time-optimization.patch ];
   postPatch = "cp ${./Cargo.lock} Cargo.lock";
 
   preConfigure = ''
@@ -82,7 +81,7 @@ in stdenv.mkDerivation {
       echo "You may need to update MACOSX_DEPLOYMENT_TARGET to match the value in make-mac.mk"
       exit 1
     fi
-    (cd rustybits && MACOSX_DEPLOYMENT_TARGET=10.13 cargo build -p zeroidc --release)
+    (cd rustybits && MACOSX_DEPLOYMENT_TARGET=10.13 cargo build -p zeroidc --release --config profile.release.lto=true)
 
     cp \
       ./rustybits/target/${stdenv.hostPlatform.rust.rustcTarget}/release/libzeroidc.a \
