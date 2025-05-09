From: "Rasmus Rendal" <rasmus@rend.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canto-curses: Fix build failure using patch from arch
Date: Fri, 09 May 2025 16:28:31 +0000
Message-ID: <405639.patch.53f83c2166e6@nixpkgs.nixlore.dev>
In-Reply-To: <405639@nixpkgs.nixlore.dev>
References: <405639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405639/commits/53f83c2166e6582dd575a0b34ac921410d991f25
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canto-curses/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ca/canto-curses/package.nix b/pkgs/by-name/ca/canto-curses/package.nix
index 78be4ecaeb2d..69e02fac6472 100644
--- a/pkgs/by-name/ca/canto-curses/package.nix
+++ b/pkgs/by-name/ca/canto-curses/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchurl,
   python3Packages,
   readline,
   ncurses,
@@ -18,6 +19,14 @@ python3Packages.buildPythonApplication rec {
     sha256 = "1vzb9n1j4gxigzll6654ln79lzbrrm6yy0lyazd9kldyl349b8sr";
   };
 
+  # Fixes the issue found here https://github.com/themoken/canto-curses/issues/59
+  patches = [
+    (fetchurl {
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/canto-curses/-/raw/6daa56bc5baebb2444c368a8208666ef484a6fc0/fix-build.patch";
+      hash = "sha256-2TMNmwjUAGyenSDqxfI+U2hNeDZaj2CivfTfpX7CKgY=";
+    })
+  ];
+
   buildInputs = [
     readline
     ncurses
