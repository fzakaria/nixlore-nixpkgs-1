From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] luakit: clear input parameters
Date: Sun, 13 Oct 2024 15:31:13 +0000
Message-ID: <348289.patch.25ede4e8fdbf@nixpkgs.nixlore.dev>
In-Reply-To: <348289@nixpkgs.nixlore.dev>
References: <348289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348289/commits/25ede4e8fdbf6552ebb73a4a087e9e819ce87f17
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/luakit/default.nix | 5 ++++-
 pkgs/top-level/all-packages.nix                          | 4 +---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/luakit/default.nix b/pkgs/applications/networking/browsers/luakit/default.nix
index 95b6958cd51c..dbdf7bd97988 100644
--- a/pkgs/applications/networking/browsers/luakit/default.nix
+++ b/pkgs/applications/networking/browsers/luakit/default.nix
@@ -7,12 +7,15 @@
 , glib-networking
 , gst_all_1
 , gtk3
-, luafilesystem
+, luajitPackages
 , luajit
 , sqlite
 , webkitgtk_4_0
 }:
 
+let
+  inherit (luajitPackages) luafilesystem;
+in
 stdenv.mkDerivation rec {
   pname = "luakit";
   version = "2.3.3";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b15df4f0cfde..525acadddf3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30778,9 +30778,7 @@ with pkgs;
 
   lime = callPackage ../development/libraries/lime { };
 
-  luakit = callPackage ../applications/networking/browsers/luakit {
-    inherit (luajitPackages) luafilesystem;
-  };
+  luakit = callPackage ../applications/networking/browsers/luakit { };
 
   looking-glass-client = callPackage ../applications/virtualization/looking-glass-client { };
 
