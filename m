From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] vinagre: remove
Date: Sat, 14 Sep 2024 13:47:33 +0000
Message-ID: <341837.patch.039893032ec0@nixpkgs.nixlore.dev>
In-Reply-To: <341837@nixpkgs.nixlore.dev>
References: <341837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341837/commits/039893032ec0535ac8d9e143c36e086bd4b84f0d
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vinagre/package.nix | 70 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 70 deletions(-)
 delete mode 100644 pkgs/by-name/vi/vinagre/package.nix

diff --git a/pkgs/by-name/vi/vinagre/package.nix b/pkgs/by-name/vi/vinagre/package.nix
deleted file mode 100644
index cf5b182ed6b1..000000000000
--- a/pkgs/by-name/vi/vinagre/package.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  gtk3,
-  gnome,
-  adwaita-icon-theme,
-  vte,
-  libxml2,
-  gtk-vnc,
-  intltool,
-  libsecret,
-  itstool,
-  wrapGAppsHook3,
-  librsvg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vinagre";
-  version = "3.22.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/vinagre/${lib.versions.majorMinor version}/vinagre-${version}.tar.xz";
-    hash = "sha256-zRzbrMolyNHev4R0VRVe55jD5nogkD34sijU7OVQXoI=";
-  };
-
-  patches = [
-    # Pull fix pending upstream inclusion for -fno-common toolchain support:
-    #   https://gitlab.gnome.org/Archive/vinagre/-/merge_requests/8
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://gitlab.gnome.org/Archive/vinagre/-/commit/c51662cf4338516773d64776c3c92796917ff2bd.diff";
-      hash = "sha256-KEdNcOMOFzu6BDRNQDqAic0PX6DunSZ4Nr9JOFJjyH4=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    itstool
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    vte
-    libxml2
-    gtk-vnc
-    libsecret
-    adwaita-icon-theme
-    librsvg
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-format-nonliteral";
-
-  passthru = {
-    updateScript = gnome.updateScript { packageName = "vinagre"; };
-  };
-
-  meta = with lib; {
-    description = "Remote desktop viewer for GNOME";
-    mainProgram = "vinagre";
-    homepage = "https://gitlab.gnome.org/Archive/vinagre";
-    license = licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 19bfd3ff3eef..aaaa2359ce1e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1603,6 +1603,7 @@ mapAliases ({
   vikunja-frontend = throw "'vikunja-frontend' has been replaced by 'vikunja'"; # Added 2024-02-19
   vimHugeX = vim-full; # Added 2022-12-04
   vim_configurable = vim-full; # Added 2022-12-04
+  vinagre = throw "'vinagre' has been removed as it has been archived upstream. Consider using 'gnome-connections' or 'remmina' instead"; # Added 2024-09-14
   vinegar = throw "'vinegar' was removed due to being blocked by Roblox, rendering the package useless"; # Added 2024-08-23
   virtmanager = throw "'virtmanager' has been renamed to/replaced by 'virt-manager'"; # Converted to throw 2023-09-10
   virtmanager-qt = throw "'virtmanager-qt' has been renamed to/replaced by 'virt-manager-qt'"; # Converted to throw 2023-09-10
