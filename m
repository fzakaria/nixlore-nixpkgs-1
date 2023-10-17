From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] etcher: 1.18.12 -> 1.18.13
Date: Tue, 17 Oct 2023 11:46:14 +0000
Message-ID: <261626.patch.7586afc3194f@nixpkgs.nixlore.dev>
In-Reply-To: <261626@nixpkgs.nixlore.dev>
References: <261626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261626/commits/7586afc3194f6e1e1f26517c3b917be5e9be72f8
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/etcher/default.nix | 8 +++-----
 pkgs/top-level/all-packages.nix    | 2 +-
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
index 4b27f35cf53c..766e2fd3e13d 100644
--- a/pkgs/tools/misc/etcher/default.nix
+++ b/pkgs/tools/misc/etcher/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , fetchurl
 , bash
-, util-linux
 , autoPatchelfHook
 , dpkg
 , makeWrapper
@@ -12,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "etcher";
-  version = "1.18.12";
+  version = "1.18.13";
 
   src = fetchurl {
     url = "https://github.com/balena-io/etcher/releases/download/v${version}/balena-etcher_${version}_amd64.deb";
-    hash = "sha256-Ucs187xTpbRJ7P32hCl8cHPxO3HCs44ZneAas043FXk=";
+    hash = "sha256-1lfm8RdmDJixx4i0ru8Isd9sHrpU6t6lZFKP9tPN5ig=";
   };
 
   # sudo-prompt has hardcoded binary paths on Linux and we patch them here
@@ -24,8 +23,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace opt/balenaEtcher/resources/app/generated/gui.js \
       --replace '/usr/bin/pkexec' '/usr/bin/pkexec", "/run/wrappers/bin/pkexec' \
-      --replace '/bin/bash' '${bash}/bin/bash' \
-      --replace '"lsblk"' '"${util-linux}/bin/lsblk"'
+      --replace '/bin/bash' '${bash}/bin/bash'
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 682b40f2a307..6acbd68aa142 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8051,7 +8051,7 @@ with pkgs;
   esshader = callPackage ../tools/graphics/esshader { };
 
   etcher = callPackage ../tools/misc/etcher {
-    electron = electron_19;
+    electron = electron_25;
   };
 
   ethercalc = callPackage ../servers/web-apps/ethercalc { };
