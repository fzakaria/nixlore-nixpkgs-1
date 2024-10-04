From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] qpaeq: get rid of libsForQt5
Date: Fri, 04 Oct 2024 02:18:15 +0000
Message-ID: <346301.patch.e7c16bade540@nixpkgs.nixlore.dev>
In-Reply-To: <346301@nixpkgs.nixlore.dev>
References: <346301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346301/commits/e7c16bade5400d60a0f081a27e912978c0f04018
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pulseaudio/qpaeq.nix | 7 +++++--
 pkgs/top-level/all-packages.nix   | 2 +-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/pulseaudio/qpaeq.nix b/pkgs/servers/pulseaudio/qpaeq.nix
index 8e899b024b49..d4dafbb858f3 100644
--- a/pkgs/servers/pulseaudio/qpaeq.nix
+++ b/pkgs/servers/pulseaudio/qpaeq.nix
@@ -1,8 +1,9 @@
-{ mkDerivation
+{ stdenv
 , makeDesktopItem
 , python3
 , lib
 , pulseaudio
+, qt5
 }:
 
 let
@@ -16,10 +17,12 @@ let
     startupNotify = false;
   };
 in
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "qpaeq";
   inherit (pulseaudio) version src;
 
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
   buildInputs = [
     ((python3.withPackages (ps: with ps; [
           pyqt5
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc43e4fd3a47..6dcea1f74b46 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24764,7 +24764,7 @@ with pkgs;
 
   # PulseAudio daemons
 
-  qpaeq = libsForQt5.callPackage ../servers/pulseaudio/qpaeq.nix { };
+  qpaeq = callPackage ../servers/pulseaudio/qpaeq.nix { };
 
   pulseaudioFull = pulseaudio.override {
     x11Support = true;
