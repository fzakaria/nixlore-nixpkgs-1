From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uboot: make buildUBoot stdenv overridable
Date: Sat, 01 Feb 2025 01:48:31 +0000
Message-ID: <378405.patch.72b052e9c4b3@nixpkgs.nixlore.dev>
In-Reply-To: <378405@nixpkgs.nixlore.dev>
References: <378405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378405/commits/72b052e9c4b3d628e1d4c338a4dd8e2b5349f30c
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 02fd32cee2c9..c189d85b8104 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -28,7 +28,7 @@
   armTrustedFirmwareRK3588,
   armTrustedFirmwareS905,
   buildPackages,
-}:
+}@pkgs:
 
 let
   defaultVersion = "2025.01";
@@ -59,6 +59,7 @@ let
       extraMakeFlags ? [ ],
       extraMeta ? { },
       crossTools ? false,
+      stdenv ? pkgs.stdenv,
       ...
     }@args:
     stdenv.mkDerivation (
