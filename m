From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] libremidi: move darwin dependencies inside expression
Date: Mon, 23 Sep 2024 13:42:58 +0000
Message-ID: <343963.patch.8d2f1602be57@nixpkgs.nixlore.dev>
In-Reply-To: <343963@nixpkgs.nixlore.dev>
References: <343963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343963/commits/8d2f1602be57fe9e98ec17ccab933c7aa8c6035a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libremidi/default.nix | 12 ++++++++----
 pkgs/top-level/all-packages.nix                  |  8 +-------
 2 files changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/libremidi/default.nix b/pkgs/development/libraries/libremidi/default.nix
index 6717b97203b7..c47ddf4beb9b 100644
--- a/pkgs/development/libraries/libremidi/default.nix
+++ b/pkgs/development/libraries/libremidi/default.nix
@@ -1,14 +1,18 @@
 { alsa-lib
 , cmake
-, CoreAudio
-, CoreFoundation
-, CoreMIDI
-, CoreServices
+, darwin
 , fetchFromGitHub
 , lib
 , stdenv
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks)
+    CoreAudio
+    CoreFoundation
+    CoreMIDI
+    CoreServices;
+in
 stdenv.mkDerivation rec {
   pname = "libremidi";
   version = "4.4.0";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08760e86bb25..81c25aa04630 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21276,13 +21276,7 @@ with pkgs;
 
   librem = callPackage ../development/libraries/librem { };
 
-  libremidi = callPackage ../development/libraries/libremidi {
-      inherit (darwin.apple_sdk.frameworks)
-        CoreAudio
-        CoreFoundation
-        CoreMIDI
-        CoreServices;
-  };
+  libremidi = callPackage ../development/libraries/libremidi { };
 
   libremines = qt6.callPackage ../games/libremines { };
 
