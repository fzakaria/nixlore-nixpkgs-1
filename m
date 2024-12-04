From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] volnoti: remove
Date: Wed, 04 Dec 2024 09:16:36 +0000
Message-ID: <361708.patch.315788b4cbcb@nixpkgs.nixlore.dev>
In-Reply-To: <361708@nixpkgs.nixlore.dev>
References: <361708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361708/commits/315788b4cbcba7cee4e9d5cb97c543b3b0866d0c
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volnoti/package.nix | 38 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/vo/volnoti/package.nix

diff --git a/pkgs/by-name/vo/volnoti/package.nix b/pkgs/by-name/vo/volnoti/package.nix
deleted file mode 100644
index 560b9cce3fd4..000000000000
--- a/pkgs/by-name/vo/volnoti/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch
-, pkg-config, dbus, gdk-pixbuf, glib, libX11, gtk2, librsvg
-, dbus-glib, autoreconfHook, wrapGAppsHook3 }:
-
-stdenv.mkDerivation {
-  pname = "volnoti-unstable";
-  version = "2013-09-23";
-
-  src = fetchFromGitHub {
-    owner = "davidbrazdil";
-    repo = "volnoti";
-    rev = "4af7c8e54ecc499097121909f02ecb42a8a60d24";
-    sha256 = "155lb7w563dkdkdn4752hl0zjhgnq3j4cvs9z98nb25k1xpmpki7";
-  };
-
-  patches = [
-    # Fix dbus interface headers. See
-    # https://github.com/davidbrazdil/volnoti/pull/10
-    (fetchpatch {
-      url = "https://github.com/davidbrazdil/volnoti/commit/623ad8ea5c3ac8720d00a2ced4b6163aae38c119.patch";
-      sha256 = "046zfdjmvhb7jrsgh04vfgi35sgy1zkrhd3bzdby3nvds1wslfam";
-    })
-  ];
-
-  nativeBuildInputs = [ pkg-config autoreconfHook wrapGAppsHook3 ];
-
-  buildInputs = [
-    dbus gdk-pixbuf glib libX11 gtk2 dbus-glib librsvg
-  ];
-
-  meta = with lib; {
-    description = "Lightweight volume notification for Linux";
-    homepage = "https://github.com/davidbrazdil/volnoti";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f0a31c36a0d6..a756f538ede7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1339,6 +1339,7 @@ mapAliases {
   virtscreen = throw "'virtscreen' has been removed, as it was broken and unmaintained"; # Added 2024-10-17
   vkBasalt = vkbasalt; # Added 2022-11-22
   vkdt-wayland = vkdt; # Added 2024-04-19
+  volnoti = throw "'volnoti' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
   vuze = throw "'vuze' was removed because it is unmaintained upstream and insecure (CVE-2018-13417). BiglyBT is a maintained fork."; # Added 2024-11-22
   inherit (libsForQt5.mauiPackages) vvave; # added 2022-05-17
 
