From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ton: remove
Date: Sun, 27 Apr 2025 11:40:55 +0000
Message-ID: <402260.patch.2003c7b30698@nixpkgs.nixlore.dev>
In-Reply-To: <402260@nixpkgs.nixlore.dev>
References: <402260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402260/commits/2003c7b306982f3ffe7740b38d73cb27e1b7e999
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/ton/package.nix | 63 ---------------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/to/ton/package.nix

diff --git a/pkgs/by-name/to/ton/package.nix b/pkgs/by-name/to/ton/package.nix
deleted file mode 100644
index 4423a274ddff..000000000000
--- a/pkgs/by-name/to/ton/package.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  git,
-  pkg-config,
-  gperf,
-  libmicrohttpd,
-  libsodium,
-  lz4,
-  openssl,
-  readline,
-  secp256k1,
-  zlib,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ton";
-  version = "2024.10";
-
-  src = fetchFromGitHub {
-    owner = "ton-blockchain";
-    repo = "ton";
-    rev = "v${version}";
-    hash = "sha256-Eab5tXP5gv9v/hu/Eh2WC/SeJ/bG1u6FKbREKB/ry9c=";
-    fetchSubmodules = true;
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    git
-    pkg-config
-  ];
-
-  buildInputs = [
-    gperf
-    libmicrohttpd
-    libsodium
-    lz4
-    openssl
-    readline
-    secp256k1
-    zlib
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Fully decentralized layer-1 blockchain designed by Telegram";
-    homepage = "https://ton.org/";
-    changelog = "https://github.com/ton-blockchain/ton/blob/v${version}/Changelog.md";
-    license = licenses.lgpl2Only;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ misuzu ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3d57844709e6..932f0a960446 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1768,6 +1768,7 @@ mapAliases {
   tokodon = plasma5Packages.tokodon;
   tokyo-night-gtk = tokyonight-gtk-theme; # Added 2024-01-28
   tomcat_connectors = apacheHttpdPackages.mod_jk; # Added 2024-06-07
+  ton = throw "'ton' has been removed as there were insufficient maintainer resources to keep up with updates"; # Added 2025-04-27
   tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
   torrenttools = throw "torrenttools has been removed due to lack of maintanance upstream"; # Added 2025-04-06
   torq = throw "torq has been removed because the project went closed source"; # Added 2024-11-24
