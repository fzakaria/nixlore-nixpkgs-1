From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] psensor: remove
Date: Sat, 14 Sep 2024 13:47:41 +0000
Message-ID: <341837.patch.8d9d116f351d@nixpkgs.nixlore.dev>
In-Reply-To: <341837@nixpkgs.nixlore.dev>
References: <341837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341837/commits/8d9d116f351dba71e459a0ddf40d8d7b76d54704
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/psensor/default.nix | 51 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 pkgs/top-level/all-packages.nix       |  4 ---
 3 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/tools/system/psensor/default.nix

diff --git a/pkgs/tools/system/psensor/default.nix b/pkgs/tools/system/psensor/default.nix
deleted file mode 100644
index 3d0fa0d62ac2..000000000000
--- a/pkgs/tools/system/psensor/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ stdenv
-, lib
-, fetchurl
-, pkg-config
-, lm_sensors
-, libgtop
-, libatasmart
-, gtk3
-, libnotify
-, udisks2
-, libXNVCtrl
-, wrapGAppsHook3
-, libappindicator
-}:
-
-stdenv.mkDerivation rec {
-  pname = "psensor";
-
-  version = "1.2.1";
-
-  src = fetchurl {
-    url = "https://wpitchoune.net/psensor/files/psensor-${version}.tar.gz";
-    sha256 = "1ark901va79gfq5p8h8dqypjgm3f8crmj37520q3slwz2rfphkq8";
-  };
-
-  nativeBuildInputs = [ pkg-config wrapGAppsHook3 ];
-
-  buildInputs = [
-    lm_sensors
-    libgtop
-    libatasmart
-    gtk3
-    libnotify
-    udisks2
-    libappindicator
-  ];
-
-  preConfigure = ''
-    NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${libXNVCtrl}/include -Wno-error"
-    NIX_LDFLAGS="$NIX_LDFLAGS -L${libXNVCtrl}/lib"
-  '';
-
-  meta = with lib; {
-    description = "Graphical hardware monitoring application for Linux";
-    homepage = "https://wpitchoune.net/psensor/";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = [ ];
-    mainProgram = "psensor";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7a416164e879..9caad6509e41 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1282,6 +1282,7 @@ mapAliases ({
   protonup = protonup-ng; # Added 2022-11-06
   proxmark3-rrg = proxmark3; # Added 2023-07-25
   proxmark3-unstable = throw "removed in favor of rfidresearchgroup fork"; # Added 2023-07-25
+  psensor = throw "'psensor' has been removed due to lack of maintenance upstream. Consider using 'mission-center', 'resources' or 'monitorets' instead"; # Added 2024-09-14
   pyls-black = throw "pyls-black has been removed from nixpkgs. Use python-lsp-black instead."; # Added 2023-01-09
   pyls-mypy = throw "pyls-mypy has been removed from nixpkgs. Use pylsp-mypy instead."; # Added 2023-01-09
   pygmentex = throw "'pygmentex' has been renamed to/replaced by 'texlive.bin.pygmentex'"; # Converted to throw 2023-09-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da9beb6548b8..0b0110bd8bfe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11682,10 +11682,6 @@ with pkgs;
 
   psudohash = callPackage ../tools/security/psudohash { };
 
-  psensor = callPackage ../tools/system/psensor {
-    libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
-  };
-
   pubs = callPackage ../tools/misc/pubs { };
 
   pulldown-cmark = callPackage ../tools/typesetting/pulldown-cmark { };
