From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnuradio_3_8: fix build
Date: Thu, 24 Oct 2024 10:11:15 +0000
Message-ID: <350910.patch.d66c7d3d3c6a@nixpkgs.nixlore.dev>
In-Reply-To: <350910@nixpkgs.nixlore.dev>
References: <350910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350910/commits/d66c7d3d3c6ab3943672c10ef71bb7c4651f5290
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/3.8.nix | 5 +++--
 pkgs/top-level/all-packages.nix          | 5 ++++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/3.8.nix b/pkgs/applications/radio/gnuradio/3.8.nix
index 11fefbb31dab..75b9065aa324 100644
--- a/pkgs/applications/radio/gnuradio/3.8.nix
+++ b/pkgs/applications/radio/gnuradio/3.8.nix
@@ -167,7 +167,7 @@ let
     gr-qtgui = {
       runtime = [
         qt5.qtbase
-        libsForQt5.qwt
+        libsForQt5.qwt6_1
       ];
       pythonRuntime = [ python.pkgs.pyqt5 ];
       cmakeEnableFlag = "GR_QTGUI";
@@ -276,6 +276,7 @@ stdenv.mkDerivation (
           sha256 = "sha256-l4dSzkXb5s3vcCeuKMMwiKfv83hFI9Yg+EMEX+sl+Uo=";
         })
       ];
+
       passthru =
         shared.passthru
         // {
@@ -292,7 +293,7 @@ stdenv.mkDerivation (
           inherit uhd;
         }
         // lib.optionalAttrs (hasFeature "gr-qtgui") {
-          inherit (libsForQt5) qwt;
+          qwt = libsForQt5.qwt6_1;
         };
       cmakeFlags =
         shared.cmakeFlags
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eba4c0b7f4c7..ba62766abb30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29162,8 +29162,11 @@ with pkgs;
   gnuradio3_8 = callPackage ../applications/radio/gnuradio/wrapper.nix {
     unwrapped = callPackage ../applications/radio/gnuradio/3.8.nix ({
       inherit (darwin.apple_sdk.frameworks) CoreAudio;
-      python = python311;
       volk = volk_2;
+      python = python311;
+      features = {
+        gr-ctrlport = false;
+      };
     } // lib.optionalAttrs stdenv.hostPlatform.isLinux {
       stdenv = pkgs.stdenvAdapters.useLibsFrom stdenv pkgs.gcc12Stdenv;
     });
