From: "Anillc" <i@anillc.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.gjs-osk: init at unstable-2024-11-19
Date: Mon, 04 Nov 2024 19:44:46 +0000
Message-ID: <353698.patch.9336871f52f7@nixpkgs.nixlore.dev>
In-Reply-To: <353698@nixpkgs.nixlore.dev>
References: <353698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353698/commits/9336871f52f706c3b58f1f224b362b8088b7bf23
X-GitHub-Login: Anillc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add gjs-osk to manually packaged extensions.

This extension unpacks data to the folder in nix store at runtime.
So we packaged manually and unpacked the data in advance instead
of using the automatically packaged version.
---
 .../gnome/extensions/gjs-osk/default.nix      | 65 +++++++++++++++++++
 .../gnome/extensions/manuallyPackaged.nix     |  1 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/desktops/gnome/extensions/gjs-osk/default.nix

diff --git a/pkgs/desktops/gnome/extensions/gjs-osk/default.nix b/pkgs/desktops/gnome/extensions/gjs-osk/default.nix
new file mode 100644
index 000000000000..e34a9fb5fb83
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/gjs-osk/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  glib,
+}:
+
+let
+  uuid = "gjsosk@vishram1123.com";
+in
+stdenv.mkDerivation rec {
+  pname = "gnome-shell-extension-gjs-osk";
+  version = "0-unstable-2024-11-19";
+
+  src = fetchFromGitHub {
+    owner = "Vishram1123";
+    repo = "gjs-osk";
+    rev = "3e461bb25ec55117b168e9d364381511cb70e1f3";
+    sha256 = "sha256-vRT3jjQTCJhf7KOSAXypYa0IMLD4xX7e2hbO3BTXfeI=";
+  };
+
+  nativeBuildInputs = [
+    glib
+  ];
+
+  postPatch = ''
+    pushd ${uuid}
+
+    # gjs-osk will unpack keycodes.tar.xz to store at runtime if keycodes does not exist.
+    mkdir keycodes
+    tar xf keycodes.tar.xz -C keycodes
+
+    sed 's/{{VERSION}}/${version}/g' -i prefs.js
+
+    popd
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    glib-compile-schemas --strict ${uuid}/schemas
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    DIR=$out/share/gnome-shell/extensions
+    mkdir -p $DIR
+    cp -r ${uuid} $DIR
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    extensionUuid = uuid;
+    extensionPortalSlug = "gjs-osk";
+  };
+
+  meta = with lib; {
+    description = "A (marginally) better on screen keyboard for GNOME 42+";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ Anillc ];
+    homepage = "https://github.com/Vishram1123/gjs-osk";
+  };
+}
diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
index b1b6e0695b2f..ccff90b2bb5f 100644
--- a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
+++ b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
@@ -5,6 +5,7 @@
   "clock-override@gnomeshell.kryogenix.org" = callPackage ./clock-override { };
   "drop-down-terminal@gs-extensions.zzrough.org" = callPackage ./drop-down-terminal { };
   "EasyScreenCast@iacopodeenosee.gmail.com" = callPackage ./EasyScreenCast { };
+  "gjsosk@vishram1123.com" = callPackage ./gjs-osk { };
   "gsconnect@andyholmes.github.io" = callPackage ./gsconnect { };
   "guillotine@fopdoodle.net" = callPackage ./guillotine { };
   "impatience@gfxmonk.net" = callPackage ./impatience { };
