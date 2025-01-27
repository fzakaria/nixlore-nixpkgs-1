From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lomiri.qtmir: Increase Mir startup timeout to fix VM tests on weaker hardware
Date: Mon, 27 Jan 2025 08:41:56 +0000
Message-ID: <377247.patch.e33c87dabac8@nixpkgs.nixlore.dev>
In-Reply-To: <377247@nixpkgs.nixlore.dev>
References: <377247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377247/commits/e33c87dabac8adf950327cc55d27304e56c338ba
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/development/qtmir/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/lomiri/development/qtmir/default.nix b/pkgs/desktops/lomiri/development/qtmir/default.nix
index 4cc4f3bb1fef..926b784eccf0 100644
--- a/pkgs/desktops/lomiri/development/qtmir/default.nix
+++ b/pkgs/desktops/lomiri/development/qtmir/default.nix
@@ -83,6 +83,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    # 10s timeout for Mir startup is too tight for VM tests on weaker hardwre (aarch64)
+    substituteInPlace src/platforms/mirserver/qmirserver_p.cpp \
+      --replace-fail 'const int timeout = RUNNING_ON_VALGRIND ? 100 : 10' 'const int timeout = RUNNING_ON_VALGRIND ? 900 : 90' \
+      --replace-fail 'const int timeout = 10' 'const int timeout = 90'
+
     substituteInPlace CMakeLists.txt \
       --replace-fail "\''${CMAKE_INSTALL_FULL_LIBDIR}/qt5/qml" "\''${CMAKE_INSTALL_PREFIX}/${qtbase.qtQmlPrefix}" \
       --replace-fail "\''${CMAKE_INSTALL_FULL_LIBDIR}/qt5/plugins/platforms" "\''${CMAKE_INSTALL_PREFIX}/${qtbase.qtPluginPrefix}/platforms" \
