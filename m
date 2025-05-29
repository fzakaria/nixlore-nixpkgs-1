From: "JollyDevelopment" <jolly.development@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tribler: add StartupWMClass for .desktop file
Date: Thu, 29 May 2025 17:40:00 +0000
Message-ID: <412140.patch.85d90bce1adc@nixpkgs.nixlore.dev>
In-Reply-To: <412140@nixpkgs.nixlore.dev>
References: <412140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412140/commits/85d90bce1adca29b4e4b26bfba63e1c104e8f943
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a8d02413d7a97d9ca963ecffe257f1ff6abb52dd)
---
 pkgs/by-name/tr/tribler/package.nix          | 4 ++++
 pkgs/by-name/tr/tribler/startupwmclass.patch | 9 +++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/tr/tribler/startupwmclass.patch

diff --git a/pkgs/by-name/tr/tribler/package.nix b/pkgs/by-name/tr/tribler/package.nix
index 0ff1b90b8f60..1747d011fd8a 100644
--- a/pkgs/by-name/tr/tribler/package.nix
+++ b/pkgs/by-name/tr/tribler/package.nix
@@ -29,6 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-fQJOs9P4y71De/+svmD7YZ4+tm/bC3rspm7SbOHlSR4=";
   };
 
+  patches = [
+    ./startupwmclass.patch
+  ];
+
   nativeBuildInputs = [
     python3.pkgs.wrapPython
     makeWrapper
diff --git a/pkgs/by-name/tr/tribler/startupwmclass.patch b/pkgs/by-name/tr/tribler/startupwmclass.patch
new file mode 100644
index 000000000000..ce1ec9e4a59a
--- /dev/null
+++ b/pkgs/by-name/tr/tribler/startupwmclass.patch
@@ -0,0 +1,9 @@
+diff --git a/build/debian/tribler/usr/share/applications/org.tribler.Tribler.desktop b/build/debian/tribler/usr/share/applications/org.tribler.Tribler.desktop
+index b0472a18d..0e0be14f3 100644
+--- a/build/debian/tribler/usr/share/applications/org.tribler.Tribler.desktop
++++ b/build/debian/tribler/usr/share/applications/org.tribler.Tribler.desktop
+@@ -7,3 +7,4 @@ Terminal=false
+ Type=Application
+ Categories=Application;Network;P2P
+ MimeType=x-scheme-handler/ppsp;x-scheme-handler/tswift;x-scheme-handler/magnet;application/x-bittorrent
++StartupWMClass=Tribler
