From: "Ivan Dimitrov" <ivan@idimitrov.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] review changes
Date: Mon, 25 Dec 2023 21:49:00 +0000
Message-ID: <276788.patch.30ca0485fa35@nixpkgs.nixlore.dev>
In-Reply-To: <276788@nixpkgs.nixlore.dev>
References: <276788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276788/commits/30ca0485fa35e950c0cd68eaf9f3046a64d3be83
X-GitHub-Login: ivandimitrov8080
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swhkd/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
index 2459b7c9239b..3525b58e34bf 100644
--- a/pkgs/by-name/sw/swhkd/package.nix
+++ b/pkgs/by-name/sw/swhkd/package.nix
@@ -1,27 +1,27 @@
 { lib
 , pkgs
-, stdenv
 , fetchFromGitHub
 , rustPlatform
+, pkg-config
 }:
 let
-  name = "swhkd";
-  version = "30f25b5bf99df5f16d91b51a7bd397c1de075085";
-  buildInputs = with pkgs; [ systemd ];
-  nativeBuildInputs = with pkgs; [ pkg-config ];
 in
 rustPlatform.buildRustPackage rec {
-  inherit name buildInputs nativeBuildInputs;
+  pname = "swhkd";
+  version = "unstable-2023-10-16";
   src = fetchFromGitHub {
     owner = "waycrate";
-    repo = name;
-    rev = version;
+    repo = "swhkd";
+    rev = "30f25b5bf99df5f16d91b51a7bd397c1de075085";
     hash = "sha256-K05v2xw7G/ZJsf62g696TOSZHMAOWf24sT9JcvvBNx0=";
   };
-  cargoHash = "sha256-E5AE18CfeX1HI/FbGDFoUDsPyG/CpJrD+8Ky7c+EQUw=";
+  cargoHash = "sha256-mHLrjNVgB5Fxo1Iv4VuHd7ZWQBIiCQK7A+BOfrYdR54=";
+  buildInputs = with pkgs; [ systemd ];
+  nativeBuildInputs = with pkgs; [ pkg-config ];
   meta = {
-    description = "Sxhkd clone for Wayland (works on TTY and X11 too)";
+    description = "A hotkey daemon for Wayland, X11 and TTY";
     homepage = "https://github.com/waycrate/swhkd";
+    changelog = "https://github.com/waycrate/swhkd/blob/main/CHANGELOG.md";
     license = lib.licenses.bsd2;
     mainProgram = "swhkd";
   };
