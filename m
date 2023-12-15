From: "Stephen Andary" <stephen@jamminmusic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] remove version from all-packages.nix, to reference explicitly in etcher
Date: Fri, 15 Dec 2023 14:44:53 +0000
Message-ID: <274476.patch.98e8f36a37ca@nixpkgs.nixlore.dev>
In-Reply-To: <274476@nixpkgs.nixlore.dev>
References: <274476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274476/commits/98e8f36a37ca2971d062a9a84fbc69ea7f2d30a6
X-GitHub-Login: andar1an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/etcher/default.nix | 2 +-
 pkgs/top-level/all-packages.nix    | 4 +---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
index 623d8cc53b7b..1e0cb418e766 100644
--- a/pkgs/tools/misc/etcher/default.nix
+++ b/pkgs/tools/misc/etcher/default.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation rec {
   pname = "etcher";
-  version = "1.18.13";
+  version = "1.18.13"; # 1.18.13 uses electron 25
 
   src = fetchurl {
     url = "https://github.com/balena-io/etcher/releases/download/v${version}/balena-etcher_${version}_amd64.deb";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c327af238bc..1effb1dc315c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8032,9 +8032,7 @@ with pkgs;
 
   esshader = callPackage ../tools/graphics/esshader { };
 
-  etcher = callPackage ../tools/misc/etcher {
-    electron = electron_25;
-  };
+  etcher = callPackage ../tools/misc/etcher { };
 
   ethercalc = callPackage ../servers/web-apps/ethercalc { };
 
