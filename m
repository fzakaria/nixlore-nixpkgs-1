From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] etcher: 1.18.13 -> 1.19.0
Date: Tue, 17 Oct 2023 11:46:15 +0000
Message-ID: <261626.patch.c8fb1da45f18@nixpkgs.nixlore.dev>
In-Reply-To: <261626@nixpkgs.nixlore.dev>
References: <261626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261626/commits/c8fb1da45f182456fb227a645843e680b158a8d5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/etcher/default.nix | 33 ++++++++++++++++--------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
index 766e2fd3e13d..352842373755 100644
--- a/pkgs/tools/misc/etcher/default.nix
+++ b/pkgs/tools/misc/etcher/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchurl
 , bash
+, asar
 , autoPatchelfHook
 , dpkg
 , makeWrapper
@@ -11,22 +12,15 @@
 
 stdenv.mkDerivation rec {
   pname = "etcher";
-  version = "1.18.13";
+  version = "1.19.0";
 
   src = fetchurl {
     url = "https://github.com/balena-io/etcher/releases/download/v${version}/balena-etcher_${version}_amd64.deb";
-    hash = "sha256-1lfm8RdmDJixx4i0ru8Isd9sHrpU6t6lZFKP9tPN5ig=";
+    hash = "sha256-twxBZfzDlvJ8Vmn4bbxWBc3gB03Do7Cvw3ownl0rxtY=";
   };
 
-  # sudo-prompt has hardcoded binary paths on Linux and we patch them here
-  # along with some other paths
-  postPatch = ''
-    substituteInPlace opt/balenaEtcher/resources/app/generated/gui.js \
-      --replace '/usr/bin/pkexec' '/usr/bin/pkexec", "/run/wrappers/bin/pkexec' \
-      --replace '/bin/bash' '${bash}/bin/bash'
-  '';
-
   nativeBuildInputs = [
+    asar
     autoPatchelfHook
     dpkg
     makeWrapper
@@ -47,13 +41,22 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin $out/share/${pname}
 
     cp -a usr/share/* $out/share
-    cp -a opt/balenaEtcher/{locales,resources} $out/share/${pname}
+    cp -a usr/lib/balena-etcher/{locales,resources} $out/share/${pname}
 
-    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
-      --add-flags $out/share/${pname}/resources/app
+    asar extract $out/share/${pname}/resources/app.asar app
 
-    substituteInPlace $out/share/applications/balena-etcher.desktop \
-      --replace /opt/balenaEtcher/balena-etcher ${pname}
+    substituteInPlace app/.webpack/renderer/main_window/index.js \
+      --replace '/usr/bin/pkexec' '/usr/bin/pkexec", "/run/wrappers/bin/pkexec' \
+      --replace '/bin/bash' '${bash}/bin/bash' \
+      --replace 'process.resourcesPath' "'$out/share/${pname}/resources'"
+
+    substituteInPlace app/.webpack/main/index.js \
+      --replace 'process.resourcesPath' "'$out/share/${pname}/resources'"
+
+    asar pack --unpack='{*.node,*.ftz,rect-overlay}' app $out/share/${pname}/resources/app.asar
+
+    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
+      --add-flags $out/share/${pname}/resources/app.asar
 
     runHook postInstall
   '';
