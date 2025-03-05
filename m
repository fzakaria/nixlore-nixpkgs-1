From: "Sean Buckley" <sean.bck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimix-cursor-theme: remove
Date: Wed, 05 Mar 2025 03:20:44 +0000
Message-ID: <387165.patch.3e30957ac42d@nixpkgs.nixlore.dev>
In-Reply-To: <387165@nixpkgs.nixlore.dev>
References: <387165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387165/commits/3e30957ac42d66cc8ba6c53a108dafdd872abf97
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/vi/vimix-cursor-theme/package.nix | 34 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/vi/vimix-cursor-theme/package.nix

diff --git a/pkgs/by-name/vi/vimix-cursor-theme/package.nix b/pkgs/by-name/vi/vimix-cursor-theme/package.nix
deleted file mode 100644
index a030580e7ff4..000000000000
--- a/pkgs/by-name/vi/vimix-cursor-theme/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  stdenvNoCC,
-  fetchFromGitHub,
-  lib,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "vimix-cursor-theme";
-  version = "2020-02-24";
-
-  src = fetchFromGitHub {
-    owner = "vinceliuice";
-    repo = "Vimix-cursors";
-    rev = version;
-    hash = "sha256-TfcDer85+UOtDMJVZJQr81dDy4ekjYgEvH1RE1IHMi4=";
-  };
-
-  installPhase = ''
-    sed -i 's/Vimix Cursors$/Vimix-Cursors/g' dist{,-white}/index.theme
-
-    install -dm 755 $out/share/icons/Vimix-Cursors{,-White}
-
-    cp -dr --no-preserve='ownership' dist/*        $out/share/icons/Vimix-Cursors
-    cp -dr --no-preserve='ownership' dist-white/*  $out/share/icons/Vimix-Cursors-White
-  '';
-
-  meta = with lib; {
-    description = "X-cursor theme inspired by Materia design and based on capitaine-cursors";
-    homepage = "https://github.com/vinceliuice/Vimix-cursors";
-    license = licenses.gpl3Only;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ redxtech ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8ccf7791d8c6..119cf699e1aa 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1561,6 +1561,7 @@ mapAliases {
   vim_configurable = vim-full; # Added 2022-12-04
   vinagre = throw "'vinagre' has been removed as it has been archived upstream. Consider using 'gnome-connections' or 'remmina' instead"; # Added 2024-09-14
   libviperfx = throw "'libviperfx' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
+  vimix-cursor-theme = throw "'vimix-cursor-theme' has been superseded by 'vimix-cursors'"; # Added 2025-03-04
   viper4linux-gui = throw "'viper4linux-gui' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
   viper4linux = throw "'viper4linux' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
   virtscreen = throw "'virtscreen' has been removed, as it was broken and unmaintained"; # Added 2024-10-17
