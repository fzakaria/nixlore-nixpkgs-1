From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dsda-launcher: 1.3.1-hotfix -> 1.4
Date: Tue, 21 Jan 2025 12:06:22 +0000
Message-ID: <375513.patch.fc0c53123858@nixpkgs.nixlore.dev>
In-Reply-To: <375513@nixpkgs.nixlore.dev>
References: <375513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375513/commits/fc0c53123858c033ed9ae2e77fa184db78f74fbf
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsda-launcher/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ds/dsda-launcher/package.nix b/pkgs/by-name/ds/dsda-launcher/package.nix
index b384911a9c35..b037e5f5d218 100644
--- a/pkgs/by-name/ds/dsda-launcher/package.nix
+++ b/pkgs/by-name/ds/dsda-launcher/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "dsda-launcher";
-  version = "1.3.1-hotfix";
+  version = "1.4";
 
   src = fetchFromGitHub {
     owner = "Pedro-Beirao";
     repo = "dsda-launcher";
-    rev = "v${version}";
-    hash = "sha256-V6VLUl148L47LjKnPe5MZCuhZSMtI0wd18i8b+7jCvk=";
+    tag = "v${version}";
+    hash = "sha256-OMgxhb+9GdLK00nl/df9QiYYewr+YEjdX2KjQWvu1mk=";
   };
 
   nativeBuildInputs = [ qt6.wrapQtAppsHook ];
@@ -24,8 +24,8 @@ stdenv.mkDerivation rec {
 
   buildPhase = ''
     runHook preBuild
-    mkdir -p "./dsda-launcher/build"
-    cd "./dsda-launcher/build"
+    mkdir -p "./src/build"
+    cd "./src/build"
     qmake6 ..
     make
     runHook postBuild
@@ -35,7 +35,6 @@ stdenv.mkDerivation rec {
     runHook preInstall
     mkdir -p $out/bin
     cp ./dsda-launcher $out/bin
-
     install -Dm444 ../icons/dsda-Launcher.desktop $out/share/applications/dsda-Launcher.desktop
     install -Dm444 ../icons/dsda-launcher.png $out/share/pixmaps/dsda-launcher.png
     runHook postInstall
