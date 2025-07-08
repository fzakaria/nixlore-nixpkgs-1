From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] openimageio_2: drop
Date: Tue, 08 Jul 2025 19:35:15 +0000
Message-ID: <423590.patch.651aae58b41a@nixpkgs.nixlore.dev>
In-Reply-To: <423590@nixpkgs.nixlore.dev>
References: <423590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423590/commits/651aae58b41a9f6463eb7190820b1d1a0bfb1cca
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/op/openimageio/2.nix | 15 ---------------
 pkgs/top-level/all-packages.nix   |  2 --
 2 files changed, 17 deletions(-)
 delete mode 100644 pkgs/by-name/op/openimageio/2.nix

diff --git a/pkgs/by-name/op/openimageio/2.nix b/pkgs/by-name/op/openimageio/2.nix
deleted file mode 100644
index d31dd2190a51..000000000000
--- a/pkgs/by-name/op/openimageio/2.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{ fetchFromGitHub, openimageio }:
-
-let
-  version = "2.5.17.0";
-in
-openimageio.overrideAttrs {
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "AcademySoftwareFoundation";
-    repo = "OpenImageIO";
-    tag = "v${version}";
-    hash = "sha256-d5LqRcqWj6E9jJYY/Pa5e7/MeuQGMjUo/hMCYRKsKeU=";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf286aadb46b..c4708986aadd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13335,8 +13335,6 @@ with pkgs;
     inherit (darwin) DarwinTools;
   };
 
-  openimageio_2 = callPackage ../by-name/op/openimageio/2.nix { };
-
   open-music-kontrollers = lib.recurseIntoAttrs {
     eteroj = callPackage ../applications/audio/open-music-kontrollers/eteroj.nix { };
     jit = callPackage ../applications/audio/open-music-kontrollers/jit.nix { };
