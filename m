From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dualsensectl: 0.6 -> 0.7, switch to meson
Date: Mon, 12 May 2025 10:27:07 +0000
Message-ID: <406416.patch.1818aa1e33cb@nixpkgs.nixlore.dev>
In-Reply-To: <406416@nixpkgs.nixlore.dev>
References: <406416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406416/commits/1818aa1e33cb85e7dc74cc2f4d1dea723e0bcec4
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dualsensectl/package.nix | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/du/dualsensectl/package.nix b/pkgs/by-name/du/dualsensectl/package.nix
index 347edafa9aee..66ec9e66deff 100644
--- a/pkgs/by-name/du/dualsensectl/package.nix
+++ b/pkgs/by-name/du/dualsensectl/package.nix
@@ -2,6 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  installShellFiles,
+  meson,
+  ninja,
   pkg-config,
   dbus,
   hidapi,
@@ -12,20 +15,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dualsensectl";
-  version = "0.6";
+  version = "0.7";
 
   src = fetchFromGitHub {
     owner = "nowrep";
     repo = "dualsensectl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Wu3TcnHoMZELC7I2PlE8z00+CycgpNd6SiZd5MjYD+I=";
+    hash = "sha256-/EPFZWpa7U4fmcdX2ycFkPgaqlKEA2cD84LBkcvVVhc=";
   };
 
-  postPatch = ''
-    substituteInPlace Makefile --replace "/usr/" "/"
-  '';
-
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    installShellFiles
+    meson
+    ninja
+    pkg-config
+  ];
 
   buildInputs = [
     dbus
@@ -33,7 +37,11 @@ stdenv.mkDerivation (finalAttrs: {
     udev
   ];
 
-  makeFlags = [ "DESTDIR=$(out)" ];
+  postInstall = ''
+    installShellCompletion --cmd dualsensectl \
+      --bash ../completion/dualsensectl \
+      --zsh ../completion/_dualsensectl
+  '';
 
   passthru = {
     tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
