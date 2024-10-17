From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] virtscreen: drop
Date: Thu, 17 Oct 2024 21:08:11 +0000
Message-ID: <349367.patch.5160edc348fa@nixpkgs.nixlore.dev>
In-Reply-To: <349367@nixpkgs.nixlore.dev>
References: <349367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349367/commits/5160edc348fa0fcf7980b53f14891c1fca305948
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/virtscreen/default.nix | 56 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/tools/admin/virtscreen/default.nix

diff --git a/pkgs/tools/admin/virtscreen/default.nix b/pkgs/tools/admin/virtscreen/default.nix
deleted file mode 100644
index a1558248f802..000000000000
--- a/pkgs/tools/admin/virtscreen/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, python3Packages
-, x11vnc
-, xrandr
-, libGL
-, qt5
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "virtscreen";
-  version = "0.3.1";
-
-  disabled = python3Packages.pythonOlder "3.6";
-
-  # No tests
-  doCheck = false;
-
-  src = fetchFromGitHub {
-    owner = "kbumsik";
-    repo = pname;
-    rev = version;
-    sha256 = "005qach6phz8w17k8kqmyd647c6jkfybczybxq0yxi5ik0s91a08";
-  };
-
-  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
-
-  propagatedBuildInputs = with python3Packages; [
-    netifaces
-    pyqt5
-    quamash
-    x11vnc
-    xrandr
-  ];
-
-  dontWrapQtApps = true;
-
-  makeWrapperArgs = [
-    "\${qtWrapperArgs[@]}"
-    # import Qt.labs.platform failed without this
-    "--prefix QML2_IMPORT_PATH : ${qt5.qtquickcontrols2.bin}/${qt5.qtbase.qtQmlPrefix}"
-  ];
-
-  postPatch = ''
-    substituteInPlace virtscreen/__main__.py \
-      --replace "'GL'" "'${libGL}/lib/libGL${stdenv.hostPlatform.extensions.sharedLibrary}'" \
-  '';
-
-  meta = with lib; {
-    description = "Make your iPad/tablet/computer as a secondary monitor on Linux";
-    homepage = "https://github.com/kbumsik/VirtScreen";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ borisbabic ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 87cec31134e5..b66387c00266 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1694,6 +1694,7 @@ mapAliases {
   vinegar = throw "'vinegar' was removed due to being blocked by Roblox, rendering the package useless"; # Added 2024-08-23
   virtmanager = throw "'virtmanager' has been renamed to/replaced by 'virt-manager'"; # Converted to throw 2023-09-10
   virtmanager-qt = throw "'virtmanager-qt' has been renamed to/replaced by 'virt-manager-qt'"; # Converted to throw 2023-09-10
+  virtscreen = throw "'virtscreen' has been removed, as it was broken and unmaintained"; # Added 2024-10-17
   vivaldi-widevine = throw "'vivaldi-widevine' has been renamed to/replaced by 'widevine-cdm'"; # Added 2023-02-25
   vkBasalt = vkbasalt; # Added 2022-11-22
   vkdt-wayland = vkdt; # Added 2024-04-19
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec449d917a51..5d2890d0d12b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33211,8 +33211,6 @@ with pkgs;
     qtermwidget = lxqt.qtermwidget_1_4;
   };
 
-  virtscreen = callPackage ../tools/admin/virtscreen { };
-
   virtual-ans = callPackage ../applications/audio/virtual-ans { };
 
   virtualbox = libsForQt5.callPackage ../applications/virtualization/virtualbox {
