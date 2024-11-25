From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sumokoin: drop
Date: Mon, 25 Nov 2024 20:02:29 +0000
Message-ID: <359091.patch.f1df7f88e3c3@nixpkgs.nixlore.dev>
In-Reply-To: <359091@nixpkgs.nixlore.dev>
References: <359091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359091/commits/f1df7f88e3c3396f17cc811fabc6889c5ff51f76
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Abandoned cryptocurrency; no upstream activity since 2021.

(cherry picked from commit 8d3e3da1863a35a77e93bb74163e4b05b26daf37)
---
 pkgs/by-name/su/sumokoin/package.nix | 58 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/su/sumokoin/package.nix

diff --git a/pkgs/by-name/su/sumokoin/package.nix b/pkgs/by-name/su/sumokoin/package.nix
deleted file mode 100644
index 5a0c31a33a1c..000000000000
--- a/pkgs/by-name/su/sumokoin/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, boost179
-, openssl
-, libsodium
-, libunwind
-, lmdb
-, unbound
-, zeromq
-}:
-
-stdenv.mkDerivation rec {
-  pname = "sumokoin";
-  version = "0.8.1.0";
-
-  src = fetchFromGitHub {
-    owner = "sumoprojects";
-    repo = "sumokoin";
-    rev = "v${version}";
-    hash = "sha256-CHZ6hh60U6mSR68CYDKMWTYyX1koF4gA7YrA1P5f0Dk=";
-  };
-
-  # disable POST_BUILD
-  postPatch = ''
-    sed -i 's/if (UNIX)/if (0)/g' src/utilities/*_utilities/CMakeLists.txt
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    boost179
-    openssl
-    libsodium
-    libunwind
-    lmdb
-    unbound
-    zeromq
-  ];
-
-  env.CXXFLAGS = "-include cstdint";
-
-  # cc1: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
-  hardeningDisable = [ "format" ];
-
-  meta = with lib; {
-    description = "Fork of Monero and a truely fungible cryptocurrency";
-    homepage = "https://www.sumokoin.org/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ wegank ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8e2839272a6a..312ef1003ec7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1162,6 +1162,7 @@ mapAliases {
   steam-run-native = steam-run; # added 2022-02-21
   StormLib = stormlib; # Added 2024-01-21
   sumneko-lua-language-server = lua-language-server; # Added 2023-02-07
+  sumokoin = throw "sumokoin has been removed as it was abandoned upstream"; # Added 2024-11-23
   swiProlog = lib.warn "swiProlog has been renamed to swi-prolog" swi-prolog; # Added 2024-09-07
   swiPrologWithGui = lib.warn "swiPrologWithGui has been renamed to swi-prolog-gui" swi-prolog-gui; # Added 2024-09-07
   swig1 = throw "swig1 has been removed as it is obsolete"; # Added 2024-08-23
