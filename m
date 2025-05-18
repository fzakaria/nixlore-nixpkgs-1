From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setserial: drop
Date: Sun, 18 May 2025 12:36:10 +0000
Message-ID: <408369.patch.1641cb75c268@nixpkgs.nixlore.dev>
In-Reply-To: <408369@nixpkgs.nixlore.dev>
References: <408369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408369/commits/1641cb75c268e5192130d41dbf9a99a2dd863837
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is over 25 years old. That's probably older than a lot of
current Nixpkgs contributors!

(cherry picked from commit 737e4f00425030c24fdd5d7ff4839c8ebee60cca)
---
 pkgs/by-name/se/setserial/package.nix | 33 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/se/setserial/package.nix

diff --git a/pkgs/by-name/se/setserial/package.nix b/pkgs/by-name/se/setserial/package.nix
deleted file mode 100644
index 05564384699a..000000000000
--- a/pkgs/by-name/se/setserial/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  groff,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "setserial";
-  version = "2.17";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/setserial/${pname}-${version}.tar.gz";
-    sha256 = "0jkrnn3i8gbsl48k3civjmvxyv9rbm1qjha2cf2macdc439qfi3y";
-  };
-
-  nativeBuildInputs = [ groff ];
-
-  installFlags = [ "DESTDIR=$(out)" ];
-
-  postConfigure = ''
-    sed -e s@/usr/man/@/share/man/@ -i Makefile
-  '';
-
-  preInstall = ''mkdir -p "$out/bin" "$out/share/man/man8"'';
-
-  meta = {
-    description = "Serial port configuration utility";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2Only;
-    mainProgram = "setserial";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 16d7546d9756..be6dee1b7c58 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1686,6 +1686,7 @@ mapAliases {
   serial-unit-testing = throw "'serial-unit-testing' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   serious-sans = throw "'serious-sans' has been renamed to 'serious-shanns', which is not currently packaged"; # Added 2025-01-26
   session-desktop-appimage = session-desktop;
+  setserial = throw "'setserial' has been removed as it had been abandoned upstream"; # Added 2025-05-18
   sequoia = sequoia-sq; # Added 2023-06-26
   sexp = sexpp; # Added 2023-07-03
   sgrep = throw "'sgrep' has been removed as it was unmaintained upstream since 1998 and broken with gcc 14"; # Added 2025-05-17
