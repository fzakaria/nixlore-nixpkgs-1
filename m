From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] gtk-frdp: Always use 0 as version prefix
Date: Sun, 11 Aug 2024 13:55:22 +0000
Message-ID: <333911.patch.cf257e9c050b@nixpkgs.nixlore.dev>
In-Reply-To: <333911@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911/commits/cf257e9c050b407ac394722f85798858b4ebc250
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.37.1 does not really matches the version in meson.build, I will
really just treat that tag as a bad one.
---
 pkgs/development/libraries/gtk-frdp/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gtk-frdp/default.nix b/pkgs/development/libraries/gtk-frdp/default.nix
index 69af8b31872e..85990866d3b6 100644
--- a/pkgs/development/libraries/gtk-frdp/default.nix
+++ b/pkgs/development/libraries/gtk-frdp/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation rec {
   pname = "gtk-frdp";
-  version = "3.37.1-unstable-2024-03-01";
+  version = "0-unstable-2024-03-01";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
   passthru = {
     updateScript = unstableGitUpdater {
       tagPrefix = "v";
+      hardcodeZeroVersion = true;
     };
   };
 
