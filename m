From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libayatana-indicator: fix cross compilation
Date: Sun, 01 Sep 2024 12:15:52 +0000
Message-ID: <338790.patch.8e2f23d65ad4@nixpkgs.nixlore.dev>
In-Reply-To: <338790@nixpkgs.nixlore.dev>
References: <338790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338790/commits/8e2f23d65ad4231d7bf3b6764cd0408ff2cfa493
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libayatana-indicator/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libayatana-indicator/package.nix b/pkgs/by-name/li/libayatana-indicator/package.nix
index 9e6f58ca7527..852c61d3ea13 100644
--- a/pkgs/by-name/li/libayatana-indicator/package.nix
+++ b/pkgs/by-name/li/libayatana-indicator/package.nix
@@ -2,6 +2,7 @@
   ayatana-ido,
   cmake,
   fetchFromGitHub,
+  glib,
   gtk3,
   lib,
   pkg-config,
@@ -21,6 +22,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    glib # for glib-mkenums
     pkg-config
   ];
 
@@ -28,6 +30,8 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ ayatana-ido ];
 
+  strictDeps = true;
+
   meta = with lib; {
     description = "Ayatana Indicators Shared Library";
     homepage = "https://github.com/AyatanaIndicators/libayatana-indicator";
