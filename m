From: "Emily Trau" <13267947+emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "gruvbox-plus-icons: init at unstable-2023-11-30"
Date: Fri, 01 Dec 2023 14:34:50 +0000
Message-ID: <271455.patch.7826c3edfc1e@nixpkgs.nixlore.dev>
In-Reply-To: <271455@nixpkgs.nixlore.dev>
References: <271455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271455/commits/7826c3edfc1e6a1847b1f7aba6fa51f1e1068a80
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  9 ------
 .../by-name/gr/gruvbox-plus-icons/package.nix | 30 -------------------
 2 files changed, 39 deletions(-)
 delete mode 100644 pkgs/by-name/gr/gruvbox-plus-icons/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b28e70986bce..de681b37fa65 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15329,15 +15329,6 @@
     githubId = 44014925;
     name = "Rexx Larsson";
   };
-  RGBCube = {
-    name = "RGBCube";
-    email = "rgbsphere+nixpkgs@gmail.com";
-    github = "RGBCube";
-    githubId = 78925721;
-    keys = [{
-      fingerprint = "jPaU3Vpm/GN0tUuDg72n2+bd9dDMWe4bnKM325eP7eI";
-    }];
-  };
   rgnns = {
     email = "jglievano@gmail.com";
     github = "rgnns";
diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
deleted file mode 100644
index 5c0424e49bc9..000000000000
--- a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, stdenvNoCC, fetchFromGitHub }:
-
-stdenvNoCC.mkDerivation {
-  pname = "gruvbox-plus-icons";
-  version = "unstable-2023-11-30";
-
-  src = fetchFromGitHub {
-    owner = "SylEleuth";
-    repo = "gruvbox-plus-icon-pack";
-    rev = "5ce3ef1ae9d8360e4aadfcf73842df9a417dd53b";
-    hash = "sha256-xS6ijyRhc9CaZVERLjqebbNsSbPoFUVTAutOjWiOUKc=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/icons
-    cp -r Gruvbox-Plus-Dark $out/share/icons/
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Icon pack for Linux desktops based on the Gruvbox color theme";
-    homepage = "https://github.com/SylEleuth/gruvbox-plus-icon-pack";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ RGBCube ];
-  };
-}
