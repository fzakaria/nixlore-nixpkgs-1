From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xcur2png: add "fix wrong math" patch
Date: Thu, 19 Sep 2024 17:14:56 +0000
Message-ID: <343074.patch.25988a2f3562@nixpkgs.nixlore.dev>
In-Reply-To: <343074@nixpkgs.nixlore.dev>
References: <343074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343074/commits/25988a2f3562a852751b116bc93d133dc286de2d
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/xcur2png/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/graphics/xcur2png/default.nix b/pkgs/tools/graphics/xcur2png/default.nix
index 0e9e26e3f0c7..6419752cac8a 100644
--- a/pkgs/tools/graphics/xcur2png/default.nix
+++ b/pkgs/tools/graphics/xcur2png/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   libpng,
   xorg,
@@ -21,6 +22,12 @@ stdenv.mkDerivation rec {
   patches = [
     # https://github.com/eworm-de/xcur2png/pull/3
     ./malloc.diff
+
+    # fix byte overflows due to off-by-one error
+    (fetchpatch {
+      url = "https://github.com/eworm-de/xcur2png/commit/aa035462d950fab35d322cb87fd2f0d702251e82.patch";
+      hash = "sha256-hlmJ/bcDSl1ADs0jp+JrAgAaMzielUSRVPad+plnSZg=";
+    })
   ];
 
   nativeBuildInputs = [
