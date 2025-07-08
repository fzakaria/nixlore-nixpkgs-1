From: "Thomas Zahner" <thomas.zahner@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcp-cutter: drop
Date: Tue, 08 Jul 2025 14:42:29 +0000
Message-ID: <423499.patch.fe3931fb6a64@nixpkgs.nixlore.dev>
In-Reply-To: <423499@nixpkgs.nixlore.dev>
References: <423499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423499/commits/fe3931fb6a643dffebdbabc95a2f7a042542aa59
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove tcp-cutter package because it no longer compiles and the source url died 2 years ago

(cherry picked from commit fab7c89af495178c8eeb2715b7cc653efba31f99)
---
 pkgs/by-name/tc/tcp-cutter/package.nix | 28 --------------------------
 pkgs/top-level/aliases.nix             |  3 ++-
 2 files changed, 2 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/tc/tcp-cutter/package.nix

diff --git a/pkgs/by-name/tc/tcp-cutter/package.nix b/pkgs/by-name/tc/tcp-cutter/package.nix
deleted file mode 100644
index 9ca1a2dd1399..000000000000
--- a/pkgs/by-name/tc/tcp-cutter/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tcp-cutter";
-  version = "1.04";
-
-  src = fetchurl {
-    url = "http://www.digitage.co.uk/digitage/files/cutter/${pname}-${version}.tgz";
-    sha256 = "100iy31a3njif6vh9gfsqrm14hac05rrflla275gd4rkxdlnqcqv";
-  };
-
-  installPhase = ''
-    install -D -m 0755 cutter $out/bin/tcp-cutter
-  '';
-
-  meta = with lib; {
-    description = "TCP/IP Connection cutting on Linux Firewalls and Routers";
-    homepage = "http://www.digitage.co.uk/digitage/software/linux-security/cutter";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.offline ];
-    mainProgram = "tcp-cutter";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2939defadd6f..5cf8d8aa080d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1850,11 +1850,12 @@ mapAliases {
   tcludp = tclPackages.tcludp; # Added 2024-10-02
   tclvfs = tclPackages.tclvfs; # Added 2024-10-02
   tclx = tclPackages.tclx; # Added 2024-10-02
+  tcp-cutter = throw "tcp-cutter has been removed because it fails to compile and the source url is dead"; # Added 2025-05-25
   tdesktop = telegram-desktop; # Added 2023-04-07
   tdom = tclPackages.tdom; # Added 2024-10-02
   teamspeak_client = teamspeak3; # Added 2024-11-07
   teamspeak5_client = teamspeak6-client; # Added 2025-01-29
-  teck-programmer = throw "teck-programmer was removed because it was broken and unmaintained"; # added 2024-08-23
+  teck-programmer = throw "teck-programmer was removed because it was broken and unmaintained"; # Added 2024-08-23
   telepathy-gabble = throw "'telepathy-gabble' has been removed as it was unmaintained, unused, broken and used outdated libraries"; # Added 2025-04-20
   telepathy-logger = throw "'telepathy-logger' has been removed as it was unmaintained, unused and broken"; # Added 2025-04-20
   teleport_13 = throw "teleport 13 has been removed as it is EOL. Please upgrade to Teleport 14 or later"; # Added 2024-05-26
