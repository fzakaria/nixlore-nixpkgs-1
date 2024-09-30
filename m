From: "jacekpoz" <jacekpoz@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbassmix: init at 2.4.12
Date: Mon, 30 Sep 2024 18:57:30 +0000
Message-ID: <345577.patch.2a780460b85c@nixpkgs.nixlore.dev>
In-Reply-To: <345577@nixpkgs.nixlore.dev>
References: <345577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345577/commits/2a780460b85ca0898ed8060820ab268051447051
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/audio/libbass/default.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix                     |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/development/libraries/audio/libbass/default.nix b/pkgs/development/libraries/audio/libbass/default.nix
index 21febc10467c..2f44827af95f 100644
--- a/pkgs/development/libraries/audio/libbass/default.nix
+++ b/pkgs/development/libraries/audio/libbass/default.nix
@@ -34,6 +34,19 @@ let
       url = "https://web.archive.org/web/20240926184106/https://www.un4seen.com/files/z/0/bass_fx24-linux.zip";
       hash = "sha256-Hul2ELwnaDV8TDRMDXoFisle31GATDkf3PdkR2K9QTs=";
     };
+
+    bassmix = {
+      h = "bassmix.h";
+      version = "2.4.12";
+      so = {
+        i686_linux = "libs/x86/libbassmix.so";
+        x86_64-linux = "libs/x86_64/libbassmix.so";
+        armv7l-linux = "libs/armhf/libbassmix.so";
+        aarch64-linux = "libs/aarch64/libbassmix.so";
+      };
+      url = "https://web.archive.org/web/20240930183631/https://www.un4seen.com/files/bassmix24-linux.zip";
+      hash = "sha256-oxxBhsjeLvUodg2SOMDH4wUy5na3nxLTqYkB+iXbOgA=";
+    };
   };
 
   dropBass = name: bass: stdenv.mkDerivation {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 288564a842f7..76508cc4bacc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20760,6 +20760,7 @@ with pkgs;
 
   libbass = (callPackage ../development/libraries/audio/libbass { }).bass;
   libbass_fx = (callPackage ../development/libraries/audio/libbass { }).bass_fx;
+  libbassmix = (callPackage ../development/libraries/audio/libbass { }).bassmix;
 
   libbde = callPackage ../development/libraries/libbde { };
 
