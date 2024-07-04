From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] emulationstation: get rid of fetchSubmodules
Date: Thu, 04 Jul 2024 00:17:21 +0000
Message-ID: <324444.patch.985e8f46740a@nixpkgs.nixlore.dev>
In-Reply-To: <324444@nixpkgs.nixlore.dev>
References: <324444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324444/commits/985e8f46740a3c2e3a32989c33223bf9af46aeec
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mental note: I need to automate this!
---
 pkgs/by-name/em/emulationstation/package.nix |  7 +++++++
 pkgs/by-name/em/emulationstation/sources.nix | 18 ++++++++++++++++--
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/emulationstation/package.nix b/pkgs/by-name/em/emulationstation/package.nix
index f82c43437901..d51db8b96571 100644
--- a/pkgs/by-name/em/emulationstation/package.nix
+++ b/pkgs/by-name/em/emulationstation/package.nix
@@ -22,6 +22,13 @@ in
 stdenv.mkDerivation {
   inherit (sources.emulationstation) pname version src;
 
+  postUnpack = ''
+    pushd $sourceRoot/external/pugixml
+    cp --verbose --archive ${sources.pugixml.src}/* .
+    chmod --recursive 744 .
+    popd
+  '';
+
   nativeBuildInputs = [
     SDL2
     cmake
diff --git a/pkgs/by-name/em/emulationstation/sources.nix b/pkgs/by-name/em/emulationstation/sources.nix
index e73601cff73e..ca15e296f4d2 100644
--- a/pkgs/by-name/em/emulationstation/sources.nix
+++ b/pkgs/by-name/em/emulationstation/sources.nix
@@ -12,8 +12,22 @@
         owner = "RetroPie";
         repo = "EmulationStation";
         rev = "v${self.version}";
-        fetchSubmodules = true;
-        hash = "sha256-J5h/578FVe4DXJx/AvpRnCIUpqBeFtmvFhUDYH5SErQ=";
+        hash = "sha256-f2gRkp+3Pp2qnvg2RBzaHPpzhAnwx0+5x1Pe3kD90xE=";
+      };
+    };
+  in
+    self;
+
+  pugixml = let
+    self = {
+      pname = "pugixml";
+      version = "1.8.1";
+
+      src = fetchFromGitHub {
+        owner = "zeux";
+        repo = "pugixml";
+        rev = "v${self.version}";
+        hash = "sha256-LbjTN1hnIbqI79C+gCdwuDG0+B/5yXf7hg0Q+cDFIf4=";
       };
     };
   in
