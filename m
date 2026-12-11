From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badvpn: drop
Date: Fri, 11 Dec 2026 20:24:57 +0000
Message-ID: <601011.patch.47521d56bb8a@nixpkgs.nixlore.dev>
In-Reply-To: <601011@nixpkgs.nixlore.dev>
References: <601011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601011/commits/47521d56bb8aead8c750fbf64d4a9483dfeb624a
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/badvpn/package.nix | 59 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 pkgs/by-name/ba/badvpn/package.nix

diff --git a/pkgs/by-name/ba/badvpn/package.nix b/pkgs/by-name/ba/badvpn/package.nix
deleted file mode 100644
index cee4346e0ce1..000000000000
--- a/pkgs/by-name/ba/badvpn/package.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  openssl,
-  nss,
-  pkg-config,
-  nspr,
-  bash,
-  debug ? false,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "badvpn";
-  version = "1.999.130";
-
-  src = fetchFromGitHub {
-    owner = "ambrop72";
-    repo = "badvpn";
-    tag = finalAttrs.version;
-    hash = "sha256-bLTDpq3ohUP+KooPvhv1/AZfdo0HwB3g9QOuE2E/pmY=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    openssl
-    nss
-    nspr
-  ];
-
-  strictDeps = true;
-
-  cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE="
-    "-DCMAKE_C_FLAGS=-O3 ${lib.optionalString (!debug) "-DNDEBUG"}"
-  ];
-
-  preConfigure = ''
-    find . -name '*.sh' -exec sed -e 's@#!/bin/sh@${stdenv.shell}@' -i '{}' ';'
-    find . -name '*.sh' -exec sed -e 's@#!/bin/bash@${bash}/bin/bash@' -i '{}' ';'
-    sed -e \
-      's/cmake_minimum_required(VERSION 2[.]8)/cmake_minimum_required(VERSION 3.5)/' \
-      -i CMakeLists.txt
-  '';
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Set of network-related (mostly VPN-related) tools";
-    homepage = "https://github.com/ambrop72/badvpn";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ raskin ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4ffc1b3f86b0..1624496e3e85 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -406,6 +406,7 @@ mapAliases {
   backlight-auto = throw "'backlight-auto' has been removed as it relies on Zig 0.12 which has been dropped."; # Added 2025-08-22
   badlion-client = throw "'badlion-client' has been discontinued; use 'lunar-client' instead."; # Added 2026-11-22
   badtouch = throw "'badtouch' has been renamed to/replaced by 'authoscope'"; # Converted to throw 2025-10-27
+  badvpn = throw "'badvpn' has been removed as it is archived upstream"; # Added 2026-12-11
   balatro-mod-manager = throw "'balatro-mod-manager' has been removed as it was discontinued"; # Added 2026-11-02
   banana-vera = throw "'banana-vera' has been removed as it relies on python3.10"; # Added 2026-02-09
   bandwidth = throw "'bandwidth' has been removed due to lack of maintenance"; # Added 2025-09-01
