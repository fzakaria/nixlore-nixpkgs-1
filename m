From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sleek: init at 2.0.2
Date: Sat, 02 Dec 2023 14:16:21 +0000
Message-ID: <271676.patch.b1437aa15a83@nixpkgs.nixlore.dev>
In-Reply-To: <271676@nixpkgs.nixlore.dev>
References: <271676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271676/commits/b1437aa15a83cc2dfd0d9af015aca1f8559e39ad
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 output                                        | 259 ++++++++++++++++++
 .../office/sleek-todo/default.nix             |  90 ++++++
 .../office/sleek-todo/package.json.patch      |  16 ++
 .../office/sleek-todo/sleek.desktop.patch     |  13 +
 pkgs/top-level/all-packages.nix               |   2 +
 5 files changed, 380 insertions(+)
 create mode 100644 output
 create mode 100644 pkgs/applications/office/sleek-todo/default.nix
 create mode 100644 pkgs/applications/office/sleek-todo/package.json.patch
 create mode 100644 pkgs/applications/office/sleek-todo/sleek.desktop.patch

diff --git a/output b/output
new file mode 100644
index 000000000000..9f1cdefb9e50
--- /dev/null
+++ b/output
@@ -0,0 +1,259 @@
+./sleek
+./sleek/sleek
+./sleek/node_modules
+./sleek/package.json
+./sleek/package.json.orig
+./sleek/yarn.lock
+./sleek/tsconfig.json
+./sleek/src
+./sleek/src/renderer
+./sleek/src/renderer/preload.d.ts
+./sleek/src/renderer/index.tsx
+./sleek/src/renderer/index.ejs
+./sleek/src/renderer/Variables.scss
+./sleek/src/renderer/ToolBar.tsx
+./sleek/src/renderer/ToolBar.scss
+./sleek/src/renderer/TodoDialog
+./sleek/src/renderer/TodoDialog/TodoDialog.tsx
+./sleek/src/renderer/TodoDialog/TodoDialog.scss
+./sleek/src/renderer/TodoDialog/RecurrencePicker.tsx
+./sleek/src/renderer/TodoDialog/RecurrencePicker.scss
+./sleek/src/renderer/TodoDialog/PriorityPicker.tsx
+./sleek/src/renderer/TodoDialog/PriorityPicker.scss
+./sleek/src/renderer/TodoDialog/PomodoroPicker.tsx
+./sleek/src/renderer/TodoDialog/PomodoroPicker.scss
+./sleek/src/renderer/TodoDialog/DatePicker.tsx
+./sleek/src/renderer/TodoDialog/DatePicker.scss
+./sleek/src/renderer/TodoDialog/AutoSuggest.tsx
+./sleek/src/renderer/TodoDialog/AutoSuggest.scss
+./sleek/src/renderer/Themes.tsx
+./sleek/src/renderer/SplashScreen.tsx
+./sleek/src/renderer/SplashScreen.scss
+./sleek/src/renderer/Shared.tsx
+./sleek/src/renderer/Settings.tsx
+./sleek/src/renderer/Settings.scss
+./sleek/src/renderer/Search.tsx
+./sleek/src/renderer/Search.scss
+./sleek/src/renderer/Prompt.tsx
+./sleek/src/renderer/Navigation.tsx
+./sleek/src/renderer/Navigation.scss
+./sleek/src/renderer/LanguageSelector.tsx
+./sleek/src/renderer/FileTabs.tsx
+./sleek/src/renderer/FileTabs.scss
+./sleek/src/renderer/Drawer
+./sleek/src/renderer/Drawer/Sorting
+./sleek/src/renderer/Drawer/Sorting/Sorting.tsx
+./sleek/src/renderer/Drawer/Sorting/Sorting.scss
+./sleek/src/renderer/Drawer/Sorting/DraggableListItem.tsx
+./sleek/src/renderer/Drawer/Sorting/DraggableListItem.scss
+./sleek/src/renderer/Drawer/Sorting/DraggableList.tsx
+./sleek/src/renderer/Drawer/Sorting/DraggableList.scss
+./sleek/src/renderer/Drawer/Filters.tsx
+./sleek/src/renderer/Drawer/Filters.scss
+./sleek/src/renderer/Drawer/Drawer.tsx
+./sleek/src/renderer/Drawer/Drawer.scss
+./sleek/src/renderer/Drawer/Attributes.tsx
+./sleek/src/renderer/Drawer/Attributes.scss
+./sleek/src/renderer/DataGrid
+./sleek/src/renderer/DataGrid/Row.tsx
+./sleek/src/renderer/DataGrid/Row.scss
+./sleek/src/renderer/DataGrid/Group.tsx
+./sleek/src/renderer/DataGrid/Grid.tsx
+./sleek/src/renderer/DataGrid/Grid.scss
+./sleek/src/renderer/DataGrid/Elements.tsx
+./sleek/src/renderer/DataGrid/DatePickerInline.tsx
+./sleek/src/renderer/ContextMenu.tsx
+./sleek/src/renderer/Coloring.scss
+./sleek/src/renderer/Archive.tsx
+./sleek/src/renderer/App.tsx
+./sleek/src/renderer/App.scss
+./sleek/src/main
+./sleek/src/main/util.tsx
+./sleek/src/main/preload.js
+./sleek/src/main/modules
+./sleek/src/main/modules/Tray.tsx
+./sleek/src/main/modules/TodoObject
+./sleek/src/main/modules/TodoObject/RestorePreviousPriority.tsx
+./sleek/src/main/modules/TodoObject/ProcessTodoObjects.tsx
+./sleek/src/main/modules/TodoObject/CreateTodoObjects.tsx
+./sleek/src/main/modules/TodoObject/CreateRecurringTodo.tsx
+./sleek/src/main/modules/TodoObject/ChangeCompleteState.tsx
+./sleek/src/main/modules/Theme.tsx
+./sleek/src/main/modules/ProcessDataRequest.tsx
+./sleek/src/main/modules/Menu.tsx
+./sleek/src/main/modules/Ipc.tsx
+./sleek/src/main/modules/HandleNotification.tsx
+./sleek/src/main/modules/Filters.tsx
+./sleek/src/main/modules/FilterLang
+./sleek/src/main/modules/FilterLang/FilterLang.js
+./sleek/src/main/modules/FilterLang/FilterQuery.js
+./sleek/src/main/modules/FilterLang/FilterLang.pegjs
+./sleek/src/main/modules/File
+./sleek/src/main/modules/File/Write.tsx
+./sleek/src/main/modules/File/Watcher.tsx
+./sleek/src/main/modules/File/File.tsx
+./sleek/src/main/modules/File/Dialog.tsx
+./sleek/src/main/modules/File/Archive.tsx
+./sleek/src/main/modules/File/Active.tsx
+./sleek/src/main/modules/Date.tsx
+./sleek/src/main/modules/Attributes.tsx
+./sleek/src/main/main.ts
+./sleek/src/main/config.tsx
+./sleek/src/locales
+./sleek/src/locales/zh.json
+./sleek/src/locales/tr.json
+./sleek/src/locales/ru.json
+./sleek/src/locales/pt.json
+./sleek/src/locales/pl.json
+./sleek/src/locales/ko.json
+./sleek/src/locales/jp.json
+./sleek/src/locales/it.json
+./sleek/src/locales/hu.json
+./sleek/src/locales/hi.json
+./sleek/src/locales/fr.json
+./sleek/src/locales/es.json
+./sleek/src/locales/en.json
+./sleek/src/locales/en-gb.json
+./sleek/src/locales/de.json
+./sleek/src/locales/cs.json
+./sleek/src/__tests__
+./sleek/src/__tests__/main
+./sleek/src/__tests__/main/Write.tsx
+./sleek/src/__tests__/main/ProcessTodoObjects.tsx
+./sleek/src/__tests__/main/HandleNotification.tsx
+./sleek/src/__tests__/main/Filters.tsx
+./sleek/src/__tests__/main/File.tsx
+./sleek/src/__tests__/main/Dialog.tsx
+./sleek/src/__tests__/main/Date.tsx
+./sleek/src/__tests__/main/CreateTodoObjects.tsx
+./sleek/src/__tests__/main/CreateRecurringTodo.tsx
+./sleek/src/__tests__/main/ChangeCompleteState.tsx
+./sleek/src/__tests__/main/Attributes.tsx
+./sleek/src/__tests__/main/Archive.tsx
+./sleek/src/__tests__/main/Active.tsx
+./sleek/src/__tests__/__mock__
+./sleek/src/__tests__/__mock__/userData
+./sleek/src/__tests__/__mock__/userData/filters.json
+./sleek/src/__tests__/__mock__/userData/config.json
+./sleek/src/__tests__/__mock__/test.txt
+./sleek/src/__tests__/__mock__/recurrence.txt
+./sleek/src/__tests__/__mock__/locked.txt
+./sleek/src/__tests__/__mock__/fileDialog.txt
+./sleek/snap
+./sleek/snap/snapcraft.yaml
+./sleek/snap/gui
+./sleek/snap/gui/sleek.desktop
+./sleek/snap/gui/sleek.desktop.orig
+./sleek/release
+./sleek/release/app
+./sleek/release/app/dist
+./sleek/release/app/dist/renderer
+./sleek/release/app/dist/renderer/index.html
+./sleek/release/app/dist/renderer/renderer.js.map
+./sleek/release/app/dist/renderer/style.css.map
+./sleek/release/app/dist/renderer/renderer.js.LICENSE.txt
+./sleek/release/app/dist/renderer/renderer.js
+./sleek/release/app/dist/renderer/style.css
+./sleek/release/app/dist/renderer/d19bb5b2d0ba3c1d77b0dbfed941d878.svg
+./sleek/release/app/dist/renderer/974eea1b945ddbbafb86.ttf
+./sleek/release/app/dist/renderer/fde643d7ca5df74f9054.otf
+./sleek/release/app/dist/renderer/028215fb03f453e38eed.ttf
+./sleek/release/app/dist/renderer/fb7c4b98959fc42ed917.otf
+./sleek/release/app/dist/main
+./sleek/release/app/dist/main/preload.js.map
+./sleek/release/app/dist/main/main.js.map
+./sleek/release/app/dist/main/main.js.LICENSE.txt
+./sleek/release/app/dist/main/preload.js
+./sleek/release/app/dist/main/main.js
+./sleek/release/app/yarn.lock
+./sleek/release/app/package.json
+./sleek/jest.setup.js
+./sleek/flatpak
+./sleek/flatpak/com.github.ransome1.sleek.desktop
+./sleek/flatpak/com.github.ransome1.sleek.appdata.xml
+./sleek/assets
+./sleek/assets/store_badges
+./sleek/assets/store_badges/Download_on_the_Mac_App_Store.png
+./sleek/assets/mas
+./sleek/assets/mas/entitlements.mas.plist
+./sleek/assets/mas/entitlements.mas.inherit.plist
+./sleek/assets/mas/entitlements.mac.plist
+./sleek/assets/icons
+./sleek/assets/icons/tray
+./sleek/assets/icons/tray/tray@4x.png
+./sleek/assets/icons/tray/tray@3x.png
+./sleek/assets/icons/tray/tray@2x.png
+./sleek/assets/icons/tray/tray@1.75x.png
+./sleek/assets/icons/tray/tray@1.5x.png
+./sleek/assets/icons/tray/tray@1.25x.png
+./sleek/assets/icons/tray/tray.png
+./sleek/assets/icons/tomato-duo.svg
+./sleek/assets/icons/sleek.ico
+./sleek/assets/icons/icon.icns
+./sleek/assets/icons/96x96.png
+./sleek/assets/icons/64x64.png
+./sleek/assets/icons/512x512.png
+./sleek/assets/icons/48x48.png
+./sleek/assets/icons/32x32.png
+./sleek/assets/icons/256x256.png
+./sleek/assets/icons/24x24.png
+./sleek/assets/icons/22x22.png
+./sleek/assets/icons/128x128.png
+./sleek/assets/fonts
+./sleek/assets/fonts/FreeSansBold.ttf
+./sleek/assets/fonts/FreeSansBold.otf
+./sleek/assets/fonts/FreeSans.ttf
+./sleek/assets/fonts/FreeSans.otf
+./sleek/assets/background.tiff
+./sleek/assets/architecture.drawio
+./sleek/assets/appx
+./sleek/assets/appx/Wide310x150Logo.png
+./sleek/assets/appx/StoreLogo.png
+./sleek/assets/appx/Square44x44Logo.png
+./sleek/assets/appx/Square150x150Logo.png
+./sleek/assets/appx/SmallTile.png
+./sleek/assets/appx/LargeTile.png
+./sleek/assets/appx/300x300.png
+./sleek/SECURITY.md
+./sleek/README.md
+./sleek/PRIVACY.md
+./sleek/LICENSE
+./sleek/FUNDING.yml
+./sleek/CONTRIBUTING.md
+./sleek/.gitignore
+./sleek/.github
+./sleek/.github/workflows
+./sleek/.github/workflows/prepare-release.yml
+./sleek/.github/workflows/code-scan.yml
+./sleek/.github/workflows/close-stale-issues.yml
+./sleek/.github/ISSUE_TEMPLATE
+./sleek/.github/ISSUE_TEMPLATE/feature_request.md
+./sleek/.github/ISSUE_TEMPLATE/bug_report.md
+./sleek/.gitattributes
+./sleek/.eslintrc.json
+./sleek/.eslintrc.js
+./sleek/.eslintignore
+./sleek/.erb
+./sleek/.erb/scripts
+./sleek/.erb/scripts/update-version-numbers.js
+./sleek/.erb/scripts/notarize.js
+./sleek/.erb/scripts/link-modules.ts
+./sleek/.erb/scripts/electron-rebuild.js
+./sleek/.erb/scripts/delete-source-maps.js
+./sleek/.erb/scripts/clean.js
+./sleek/.erb/scripts/check-port-in-use.js
+./sleek/.erb/scripts/check-node-env.js
+./sleek/.erb/scripts/check-native-dep.js
+./sleek/.erb/scripts/check-build-exists.ts
+./sleek/.erb/scripts/.eslintrc
+./sleek/.erb/configs
+./sleek/.erb/configs/webpack.paths.ts
+./sleek/.erb/configs/webpack.config.renderer.prod.ts
+./sleek/.erb/configs/webpack.config.renderer.dev.ts
+./sleek/.erb/configs/webpack.config.renderer.dev.dll.ts
+./sleek/.erb/configs/webpack.config.preload.dev.ts
+./sleek/.erb/configs/webpack.config.main.prod.ts
+./sleek/.erb/configs/webpack.config.eslint.ts
+./sleek/.erb/configs/webpack.config.base.ts
+./sleek/.erb/configs/.eslintrc
+./sleek/.editorconfig
diff --git a/pkgs/applications/office/sleek-todo/default.nix b/pkgs/applications/office/sleek-todo/default.nix
new file mode 100644
index 000000000000..d0ac8dd514ff
--- /dev/null
+++ b/pkgs/applications/office/sleek-todo/default.nix
@@ -0,0 +1,90 @@
+{ mkYarnPackage
+, fetchFromGitHub
+, electron_25
+, wrapGAppsHook
+, nix-update-script
+, lib
+}:
+
+mkYarnPackage rec {
+  pname = "sleek-todo";
+  version = "2.0.2";
+
+  src = fetchFromGitHub {
+    owner = "ransome1";
+    repo = "sleek";
+    rev = "v${version}";
+    hash = "sha256-6jMJP09SjRSc0l51Dk1fCDQ7iq1rn4393VEvh/Oc9cM=";
+  };
+
+  packageJSONDir = src;
+
+  nativeBuildInputs = [ wrapGAppsHook ];
+
+  patches = [
+    ./package.json.patch
+    ./sleek.desktop.patch
+  ];
+
+  postPatch = ''
+    #substituteInPlace src/scss/style.scss --replace '../../node_modules' $node_modules
+    substituteInPlace package.json \
+      --replace 'yarn' 'yarn --offline' \
+      --replace 'electron-builder' 'electron-builder -c.electronDist=${electron_25}/lib/electron -c.electronVersion=${electron_25.version}'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn --offline run dir
+
+    runHook postBuild
+  '';
+
+  doCheck = false;
+  checkPhase = ''
+    runHook preCheck
+
+    yarn --offline run test
+
+    runHook postBuild
+  '';
+
+  /*installPhase = ''
+    runHook preInstall
+
+    mkdir -vp  $out/opt/sleek $out/share/{icons,applications}
+
+    cp -r deps/sleek/dist/linux-unpacked/{locales,resources{,.pak}} $out/opt/sleek
+    makeWrapper '${electron_25}/bin/electron' "$out/bin/sleek" \
+      --add-flags $out/opt/sleek/resources/app.asar
+
+    cp deps/sleek/snap/gui/sleek.desktop $out/share/applications/
+
+    for icon in deps/sleek/assets/icons/*.png
+    do
+      basename=$(basename $icon)
+      size=''${basename%.png}
+      install -vD $icon $out/share/icons/hicolor/$size/apps/sleek.png
+    done
+
+    runHook postInstall
+  '';*/
+
+  installPhase = ''
+    cd deps
+    find .
+  '';
+
+  doDist = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    homepage = "https://github.com/ransome1/sleek";
+    description = "A GUI todo.txt manager";
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ annaaurora ];
+  };
+}
diff --git a/pkgs/applications/office/sleek-todo/package.json.patch b/pkgs/applications/office/sleek-todo/package.json.patch
new file mode 100644
index 000000000000..339d1a9b95dc
--- /dev/null
+++ b/pkgs/applications/office/sleek-todo/package.json.patch
@@ -0,0 +1,16 @@
+diff --git a/package.json b/package.json
+index 66b30a9..dfd2a51 100755
+--- a/package.json
++++ b/package.json
+@@ -46,10 +46,7 @@
+       "icon": "assets/icons/sleek.png",
+       "category": "ProjectManagement",
+       "target": [
+-        "deb",
+-        "freebsd",
+-        "rpm",
+-        "AppImage"
++        "dir"
+       ]
+     },
+     "mac": {
diff --git a/pkgs/applications/office/sleek-todo/sleek.desktop.patch b/pkgs/applications/office/sleek-todo/sleek.desktop.patch
new file mode 100644
index 000000000000..c72cb5ac231d
--- /dev/null
+++ b/pkgs/applications/office/sleek-todo/sleek.desktop.patch
@@ -0,0 +1,13 @@
+diff --git a/snap/gui/sleek.desktop b/snap/gui/sleek.desktop
+index ce43c15..1539382 100755
+--- a/snap/gui/sleek.desktop
++++ b/snap/gui/sleek.desktop
+@@ -3,7 +3,7 @@ Name=sleek
+ Exec=sleek %U
+ Terminal=false
+ Type=Application
+-Icon=${SNAP}/meta/gui/icon.png
++Icon=sleek
+ StartupWMClass=sleek
+ Comment=todo.txt manager for Linux, free and open-source (FOSS)
+ Categories=ProjectManagement
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cec2fdf4bddc..0d5f00bcf7be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17225,6 +17225,8 @@ with pkgs;
 
   sleek = callPackage ../development/tools/database/sleek { };
 
+  sleek-todo = callPackage ../applications/office/sleek-todo { };
+
   smlfmt = callPackage ../development/tools/smlfmt { };
 
   # smlnjBootstrap should be redundant, now that smlnj works on Darwin natively
