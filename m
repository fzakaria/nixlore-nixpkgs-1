From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyenae: drop
Date: Fri, 04 Apr 2025 18:10:04 +0000
Message-ID: <396079.patch.28406601dc25@nixpkgs.nixlore.dev>
In-Reply-To: <396079@nixpkgs.nixlore.dev>
References: <396079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396079/commits/28406601dc250e4d43754381b69e969f503c6326
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyenae/package.nix | 34 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/hy/hyenae/package.nix

diff --git a/pkgs/by-name/hy/hyenae/package.nix b/pkgs/by-name/hy/hyenae/package.nix
deleted file mode 100644
index f4f3152338e8..000000000000
--- a/pkgs/by-name/hy/hyenae/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libdnet,
-  pkg-config,
-  libpcap,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "hyenae";
-  version = "0.36-1";
-
-  enableParallelBuilding = true;
-
-  src = fetchurl {
-    url = "mirror://sourceforge/hyenae/${version}/hyenae-${version}.tar.gz";
-    sha256 = "1f3x4yn9a9p4f4wk4l8pv7hxfjc8q7cv20xzf7ky735sq1hj0xcg";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    libdnet
-    libpcap
-  ];
-
-  meta = {
-    description = "";
-    homepage = "https://sourceforge.net/projects/hyenae/";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.marcweber ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 042b02d713a4..d0fbdedb3832 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -797,6 +797,7 @@ mapAliases {
   ht-rust = throw "'ht-rust' has been renamed to/replaced by 'xh'"; # Converted to throw 2024-10-17
   hydra_unstable = hydra; # Added 2024-08-22
   hydron = throw "hydron has been removed as the project has been archived upstream since 2022 and is affected by a severe remote code execution vulnerability";
+  hyenae = throw "hyenae has been removed because it fails to build and was unmaintained for 15 years"; # Added 2025-04-04
   hyprgui = throw "hyprgui has been removed as the repository is deleted"; # Added 2024-12-27
   hyprlauncher = throw "hyprlauncher has been removed as the repository is deleted"; # Added 2024-12-27
   hyprwall = throw "hyprwall has been removed as the repository is deleted"; # Added 2024-12-27
