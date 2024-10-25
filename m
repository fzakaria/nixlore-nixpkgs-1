From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lomiri.lomiri-url-dispatcher: Split library into separate output
Date: Fri, 25 Oct 2024 16:51:18 +0000
Message-ID: <351228.patch.4d3d768e4384@nixpkgs.nixlore.dev>
In-Reply-To: <351228@nixpkgs.nixlore.dev>
References: <351228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351228/commits/4d3d768e438422e09585f5284858cb48fc157a64
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reduce the download closure of libayatana-common from 962.7M to 63.2M.
Not every libayatana-common user needs to install Lomiri now :)
---
 .../lomiri/services/lomiri-url-dispatcher/default.nix       | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
index 77e22e646fbc..d26ae0780da2 100644
--- a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [
     "out"
     "dev"
+    "lib"
   ];
 
   patches = [
@@ -150,6 +151,11 @@ stdenv.mkDerivation (finalAttrs: {
     wrapQtApp $out/bin/lomiri-url-dispatcher-gui
   '';
 
+  postFixup = ''
+    moveToOutput share $out
+    moveToOutput libexec $out
+  '';
+
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     updateScript = gitUpdater { };
