From: "ojii3" <84656786+OJII3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kdeconnect-macos: init at master-5196-macos
Date: Mon, 14 Jul 2025 10:23:47 +0000
Message-ID: <425048.patch.e8bcdcdb4153@nixpkgs.nixlore.dev>
In-Reply-To: <425048@nixpkgs.nixlore.dev>
References: <425048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425048/commits/e8bcdcdb415329560008b186b057b6acc260de8d
X-GitHub-Login: OJII3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              |  6 +++
 pkgs/by-name/kd/kdeconnect-macos/package.nix | 54 ++++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/kd/kdeconnect-macos/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 67a635615292..1a0d840897d9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18710,6 +18710,12 @@
     githubId = 31112680;
     name = "oidro";
   };
+  ojii3 = {
+    name = "OJII3";
+    email = "ojii3.dev@gmail.com";
+    github = "OJII3";
+    githubId = 84656786;
+  };
   ok-nick = {
     email = "nick.libraries@gmail.com";
     github = "ok-nick";
diff --git a/pkgs/by-name/kd/kdeconnect-macos/package.nix b/pkgs/by-name/kd/kdeconnect-macos/package.nix
new file mode 100644
index 000000000000..0a7a1a005bb0
--- /dev/null
+++ b/pkgs/by-name/kd/kdeconnect-macos/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  undmg,
+  runCommand,
+}:
+
+let
+  self = stdenv.mkDerivation rec {
+    pname = "kdeconnect-macos";
+    version = "master-5196-macos";
+
+    src = fetchurl ({
+      url = "https://cdn.kde.org/ci-builds/network/kdeconnect-kde/master/macos-arm64/kdeconnect-kde-${version}-clang-arm64.dmg";
+      hash = "sha256-q4hbWJJNYsF2YjGguTdb+gwg7FxUpZ9LHlriWNfCKpM="; # This will need to be updated with actual hash
+    });
+
+    sourceRoot = ".";
+
+    nativeBuildInputs = [ undmg ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/Applications
+      cp -r *.app $out/Applications/
+
+      runHook postInstall
+    '';
+
+    meta = with lib; {
+      description = "Multi-platform app that allows your devices to communicate (macOS version)";
+      longDescription = ''
+        KDE Connect is a multi-platform application that allows your devices to
+        communicate. This is the official macOS version built from KDE's CI system.
+
+        Features:
+        - Share files and links between devices
+        - Remote input: Use your phone as a touchpad and keyboard
+        - Multimedia remote control
+        - WiFi connection: No USB wire or Bluetooth needed
+        - RSA 2048-bit encryption
+      '';
+      homepage = "https://kdeconnect.kde.org/";
+      changelog = "https://kde.org/announcements/gear/${version} /";
+      license = licenses.gpl2Plus;
+      maintainers = with maintainers; [ ojii3 ];
+      platforms = [ "aarch64-darwin" ];
+      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    };
+  };
+in
+self
