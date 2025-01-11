From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gruvbox-plus-icons: add option to override colors
Date: Sat, 11 Jan 2025 13:06:46 +0000
Message-ID: <372925.patch.36e6ae86fc1f@nixpkgs.nixlore.dev>
In-Reply-To: <372925@nixpkgs.nixlore.dev>
References: <372925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372925/commits/36e6ae86fc1f4bedd8c53c33768617e57a250f6d
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gr/gruvbox-plus-icons/folder-color.patch        | 13 +++++++++++++
 pkgs/by-name/gr/gruvbox-plus-icons/package.nix      |  5 +++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/gr/gruvbox-plus-icons/folder-color.patch

diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/folder-color.patch b/pkgs/by-name/gr/gruvbox-plus-icons/folder-color.patch
new file mode 100644
index 000000000000..b6c762ab2c38
--- /dev/null
+++ b/pkgs/by-name/gr/gruvbox-plus-icons/folder-color.patch
@@ -0,0 +1,13 @@
+diff --git a/scripts/folders-color-chooser b/scripts/folders-color-chooser
+index 749725212..989bdf78c 100755
+--- a/scripts/folders-color-chooser
++++ b/scripts/folders-color-chooser
+@@ -33,6 +33,8 @@ icon_pack_path() {
+     echo "${XDG_DATA_HOME:-"${HOME}/.local/share"}/icons/${icon_pack_theme}"
+   elif [[ -d "${HOME}/.icons/${icon_pack_theme}" ]]; then
+     echo "${HOME}/.icons/${icon_pack_theme}"
++  elif [[ -d "$out/share/icons/${icon_pack_theme}" ]]; then
++    echo "$out/share/icons/${icon_pack_theme}"
+   else
+     data_dirs=$(echo "${XDG_DATA_DIRS:-"/usr/local/share:/usr/share"}" | tr ":" "\n")
+     for path in $data_dirs; do
diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
index 15527d5a3b71..a0e610a6d52c 100644
--- a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
+++ b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
@@ -7,6 +7,7 @@
   gnome-icon-theme,
   hicolor-icon-theme,
   nix-update-script,
+  folder-color ? "plasma", # Supported colors: black blue caramel citron firebrick gold green grey highland jade lavender lime olive orange pistachio plasma pumpkin purple red rust sapphire tomato violet white yellow
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -20,6 +21,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-MCof2CFQfh/ChFNlsxw9BmrFf1A804HzWoHJdNsrW74=";
   };
 
+  patches = [ ./folder-color.patch ];
+
   nativeBuildInputs = [ gtk3 ];
 
   propagatedBuildInputs = [
@@ -33,6 +36,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     mkdir -p $out/share/icons
     cp -r Gruvbox-Plus-Dark $out/share/icons/
+    patchShebangs scripts/folders-color-chooser
+    ./scripts/folders-color-chooser -c ${folder-color}
     gtk-update-icon-cache $out/share/icons/Gruvbox-Plus-Dark
 
     runHook postInstall
