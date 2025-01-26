From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-sharp{,-glib}-{1,2}_0: fix strictDeps build
Date: Sun, 26 Jan 2025 13:46:26 +0000
Message-ID: <376971.patch.fe5fe34a60eb@nixpkgs.nixlore.dev>
In-Reply-To: <376971@nixpkgs.nixlore.dev>
References: <376971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376971/commits/fe5fe34a60eb2b1ce8741647e76334be44423ed2
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/dbus-sharp-glib/dbus-sharp-glib-1.0.nix            | 1 +
 pkgs/development/libraries/dbus-sharp-glib/default.nix           | 1 +
 pkgs/development/libraries/dbus-sharp/dbus-sharp-1.0.nix         | 1 +
 pkgs/development/libraries/dbus-sharp/default.nix                | 1 +
 4 files changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/dbus-sharp-glib/dbus-sharp-glib-1.0.nix b/pkgs/development/libraries/dbus-sharp-glib/dbus-sharp-glib-1.0.nix
index f5cad9f4bf7a..077c52be3735 100644
--- a/pkgs/development/libraries/dbus-sharp-glib/dbus-sharp-glib-1.0.nix
+++ b/pkgs/development/libraries/dbus-sharp-glib/dbus-sharp-glib-1.0.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    mono # gmcs
   ];
   buildInputs = [
     mono
diff --git a/pkgs/development/libraries/dbus-sharp-glib/default.nix b/pkgs/development/libraries/dbus-sharp-glib/default.nix
index 9e5762e6cd52..538a14597b10 100644
--- a/pkgs/development/libraries/dbus-sharp-glib/default.nix
+++ b/pkgs/development/libraries/dbus-sharp-glib/default.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    mono # gmcs
   ];
   buildInputs = [
     mono
diff --git a/pkgs/development/libraries/dbus-sharp/dbus-sharp-1.0.nix b/pkgs/development/libraries/dbus-sharp/dbus-sharp-1.0.nix
index 55a9ddbc727c..e949ebb05fe5 100644
--- a/pkgs/development/libraries/dbus-sharp/dbus-sharp-1.0.nix
+++ b/pkgs/development/libraries/dbus-sharp/dbus-sharp-1.0.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    mono # gmcs
   ];
   buildInputs = [ mono ];
 
diff --git a/pkgs/development/libraries/dbus-sharp/default.nix b/pkgs/development/libraries/dbus-sharp/default.nix
index ba20951653eb..31bb564d3a5a 100644
--- a/pkgs/development/libraries/dbus-sharp/default.nix
+++ b/pkgs/development/libraries/dbus-sharp/default.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    mono4 # gmcs
   ];
 
   # Use msbuild when https://github.com/NixOS/nixpkgs/pull/43680 is merged
