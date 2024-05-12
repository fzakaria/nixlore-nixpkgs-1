From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meteo: Add missing glib-networking
Date: Sun, 12 May 2024 14:25:47 +0000
Message-ID: <311080.patch.a87c1c2c9eea@nixpkgs.nixlore.dev>
In-Reply-To: <311080@nixpkgs.nixlore.dev>
References: <311080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311080/commits/a87c1c2c9eea86db3f8cd538c30e3b012af0fd93
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can easily reproduce the issue with GIO_EXTRA_MODULES= com.gitlab.bitseater.meteo.

(cherry picked from commit e9026e154565d75b1bbadeb9746a47888589eda4)
---
 pkgs/applications/networking/weather/meteo/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/weather/meteo/default.nix b/pkgs/applications/networking/weather/meteo/default.nix
index 45da18f8f7be..5f1024f72824 100644
--- a/pkgs/applications/networking/weather/meteo/default.nix
+++ b/pkgs/applications/networking/weather/meteo/default.nix
@@ -11,6 +11,7 @@
 , vala
 , wrapGAppsHook
 , glib
+, glib-networking
 , gtk3
 , json-glib
 , libappindicator
@@ -42,6 +43,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     glib
+    glib-networking # see #311066
     gtk3
     json-glib
     libappindicator
