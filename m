From: "Stefano De Vuono" <io@stefanodevuono.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remove xeus-zmq reference to xeus 3.2.0
Date: Fri, 28 Feb 2025 05:02:00 +0000
Message-ID: <385730.patch.e8598f846c64@nixpkgs.nixlore.dev>
In-Reply-To: <385730@nixpkgs.nixlore.dev>
References: <385730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385730/commits/e8598f846c64edffebb995a090720124da95361b
X-GitHub-Login: StefanoDeVuono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xeus-zmq/package.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/by-name/xe/xeus-zmq/package.nix b/pkgs/by-name/xe/xeus-zmq/package.nix
index 205d987ac317..ae4374163458 100644
--- a/pkgs/by-name/xe/xeus-zmq/package.nix
+++ b/pkgs/by-name/xe/xeus-zmq/package.nix
@@ -12,21 +12,6 @@
   zeromq,
 }:
 
-let
-  # Nixpkgs moved to xeus 5.2.0, but we need 3.2.0
-  xeus_3_2_0 = xeus.overrideAttrs (oldAttrs: {
-    version = "3.2.0";
-
-    src = fetchFromGitHub {
-      owner = "jupyter-xeus";
-      repo = "xeus";
-      version = "3.2.0";
-      sha256 = "sha256-D/dJ0SHxTHJw63gHD6FRZS7O2TVZ0voIv2mQASEjLA8=";
-    };
-  });
-
-in
-
 clangStdenv.mkDerivation rec {
   pname = "xeus-zmq";
   version = "1.3.0";
