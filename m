From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grun: drop
Date: Sat, 29 Mar 2025 22:36:52 +0000
Message-ID: <394449.patch.97d01f5cc533@nixpkgs.nixlore.dev>
In-Reply-To: <394449@nixpkgs.nixlore.dev>
References: <394449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394449/commits/97d01f5cc533c865f37faeef6ab2636d5e679e68
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grun/package.nix | 42 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/gr/grun/package.nix

diff --git a/pkgs/by-name/gr/grun/package.nix b/pkgs/by-name/gr/grun/package.nix
deleted file mode 100644
index 0401b6d3a332..000000000000
--- a/pkgs/by-name/gr/grun/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gtk2,
-  pkg-config,
-  autoreconfHook,
-}:
-
-stdenv.mkDerivation {
-  pname = "grun";
-  version = "0.9.3";
-
-  src = fetchFromGitHub {
-    owner = "lrgc";
-    repo = "grun";
-    rev = "release_0_9_3";
-    hash = "sha256-VbvX0wrgMIPmPnu3aQdtQ6H0X3umi8aJ42QvmmeMrJ0=";
-  };
-
-  buildInputs = [
-    gtk2
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-  ];
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  meta = {
-    description = "Application launcher written in C and using GTK for the interface";
-    mainProgram = "grun";
-    homepage = "https://github.com/lrgc/grun";
-    platforms = lib.platforms.linux;
-    license = with lib.licenses; [ gpl2Only ];
-    maintainers = with lib.maintainers; [ _3JlOy-PYCCKUi ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dd3de5da4ec4..e0ba886f6db3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -652,6 +652,7 @@ mapAliases {
   green-pdfviewer = throw "'green-pdfviewer' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
   gringo = clingo; # added 2022-11-27
   grub2_full = grub2; # Added 2022-11-18
+  grun = throw "grun has been removed due to lack of maintenance upstream and depending on gtk2"; # Added 2025-03-29
   gtetrinet = throw "'gtetrinet' has been removed because it depends on GNOME 2 libraries"; # Added 2024-06-27
   gtk-engine-bluecurve = "'gtk-engine-bluecurve' has been removed as it has been archived upstream."; # Added 2024-12-04
   gtk2fontsel = throw "'gtk2fontsel' has been removed due to lack of maintenance upstream. GTK now has a built-in font chooser so it's no longer needed for newer apps"; # Added 2024-10-19
