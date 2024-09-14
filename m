From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] gnome-hexgl: remove
Date: Sat, 14 Sep 2024 13:47:34 +0000
Message-ID: <341837.patch.c92c230c3552@nixpkgs.nixlore.dev>
In-Reply-To: <341837@nixpkgs.nixlore.dev>
References: <341837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341837/commits/c92c230c35527fd713905dbd2e355396d7aff45d
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gnome-hexgl/default.nix | 44 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 pkgs/top-level/all-packages.nix    |  2 --
 3 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/games/gnome-hexgl/default.nix

diff --git a/pkgs/games/gnome-hexgl/default.nix b/pkgs/games/gnome-hexgl/default.nix
deleted file mode 100644
index 41cc79f26c2e..000000000000
--- a/pkgs/games/gnome-hexgl/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib, stdenv
-, fetchFromGitHub
-, ninja
-, meson
-, pkg-config
-, gthree
-, gsound
-, libepoxy
-, gtk3
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-hexgl";
-  version = "unstable-2020-07-24";
-
-  src = fetchFromGitHub {
-    owner = "alexlarsson";
-    repo = "gnome-hexgl";
-    rev = "f47a351055a235730795341dcd6b2397cc4bfa0c";
-    sha256 = "yZWGymaSUfnCP8VAEdDH64w0muSnRK/XPi1/IqTrE4k=";
-  };
-
-  nativeBuildInputs = [
-    ninja
-    meson
-    pkg-config
-  ];
-
-  buildInputs = [
-    gthree
-    gsound
-    libepoxy
-    gtk3
-  ];
-
-  meta = with lib; {
-    description = "Gthree port of HexGL";
-    mainProgram = "gnome-hexgl";
-    homepage = "https://github.com/alexlarsson/gnome-hexgl";
-    license = licenses.mit;
-    maintainers = [ ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index aaaa2359ce1e..548d8930055d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -563,6 +563,7 @@ mapAliases ({
   gnatcoll-db2ada   = gnatPackages.gnatcoll-db2ada; # Added 2024-02-25
   gnatinspect = gnatPackages.gnatinspect; # Added 2024-02-25
   gnome-firmware-updater = gnome-firmware; # added 2022-04-14
+  gnome-hexgl = throw "'gnome-hexgl' has been removed due to lack of maintenance upstream"; # Added 2024-09-14
   gnome-passwordsafe = gnome-secrets; # added 2022-01-30
   gnome-mpv = throw "'gnome-mpv' has been renamed to/replaced by 'celluloid'"; # Converted to throw 2023-09-10
   gnome-resources = resources; # added 2023-12-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7af2a949ef06..9a9a97cdd5e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35042,8 +35042,6 @@ with pkgs;
 
   gamepad-tool = callPackage ../games/gamepad-tool { };
 
-  gnome-hexgl = callPackage ../games/gnome-hexgl { };
-
   gotypist = callPackage ../games/gotypist { };
 
   heroic-unwrapped = callPackage ../games/heroic {
