From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winhelpcgi: drop
Date: Sat, 14 Jun 2025 08:52:43 +0000
Message-ID: <416646.patch.f8f093166fff@nixpkgs.nixlore.dev>
In-Reply-To: <416646@nixpkgs.nixlore.dev>
References: <416646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416646/commits/f8f093166ffff744385fce0d134b311f4c0bd6a4
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build with GCC 14 and unmaintained upstream since 2009 [1].

[1] https://www.herdsoft.com/ftp/downloads.html#winhelpcgi
---
 pkgs/by-name/wi/winhelpcgi/package.nix | 35 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/wi/winhelpcgi/package.nix

diff --git a/pkgs/by-name/wi/winhelpcgi/package.nix b/pkgs/by-name/wi/winhelpcgi/package.nix
deleted file mode 100644
index 19141ca03382..000000000000
--- a/pkgs/by-name/wi/winhelpcgi/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  libwmf,
-  libpng12,
-  pkg-config,
-  lib,
-}:
-stdenv.mkDerivation {
-  pname = "winhelpcgi";
-  version = "1.0-rc3";
-
-  src = fetchurl {
-    url = "http://www.herdsoft.com/ftp/winhelpcgi_1.0-1.tar.gz";
-    sha256 = "sha256-9HIs50ZGoTfGixD9c/DQs0KJMQtmfsDVB8qRMnQtXNw=";
-
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    libwmf
-    libpng12
-  ];
-
-  meta = {
-    description = "CGI module for Linux, Solaris, MacOS X and AIX to read Windows Help Files";
-    mainProgram = "winhelpcgi.cgi";
-    homepage = "http://www.herdsoft.com/linux/produkte/winhelpcgi.html";
-    license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.shlevy ];
-    platforms = lib.platforms.linux;
-    broken = stdenv.hostPlatform.isAarch64;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3f0235e09a09..e8409a5f1ca6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2063,6 +2063,7 @@ mapAliases {
   wg-bond = throw "'wg-bond' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   whatsapp-for-linux = wasistlos; # Added 2025-01-30
   wineWayland = wine-wayland;
+  winhelpcgi = throw "'winhelpcgi' has been removed as it was unmaintained upstream and broken with GCC 14"; # Added 2025-06-14
   win-virtio = virtio-win; # Added 2023-10-17
   wireguard-vanity-address = throw "'wireguard-vanity-address' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
   wkhtmltopdf-bin = wkhtmltopdf; # Added 2024-07-17
