From: "Spencer Heywood" <github@heywoodlh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] choose-gui: fix x86_64-darwin build
Date: Tue, 12 Nov 2024 23:20:03 +0000
Message-ID: <355550.patch.d69eac078539@nixpkgs.nixlore.dev>
In-Reply-To: <355550@nixpkgs.nixlore.dev>
References: <355550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355550/commits/d69eac078539d2a95ba99f6249fa46d7f917dc93
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/choose-gui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
index bbf1ff2a8578..da7d1e6e7be9 100644
--- a/pkgs/by-name/ch/choose-gui/package.nix
+++ b/pkgs/by-name/ch/choose-gui/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xcbuild,
-  darwin,
+  apple-sdk_11,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,11 +19,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ xcbuild ];
 
-  buildInputs = [ darwin.apple_sdk.frameworks.Cocoa ];
+  buildInputs = [ apple-sdk_11 ];
 
   buildPhase = ''
     runHook preBuild
-    xcodebuild -arch ${stdenv.hostPlatform.darwinArch} -configuration Release SYMROOT="./output" build
+    xcodebuild -configuration Release SYMROOT="./output" HOME="$(mktemp -d)" build
     cp ./output/Release/choose choose
     runHook postBuild
   '';
