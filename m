From: "Daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtscrcpy: set version to 3.0.1
Date: Mon, 09 Dec 2024 10:36:40 +0000
Message-ID: <363525.patch.5fbc3bcff22c@nixpkgs.nixlore.dev>
In-Reply-To: <363525@nixpkgs.nixlore.dev>
References: <363525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363525/commits/5fbc3bcff22c4589aa1b1fdea94b5a2b1f7bc485
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream tag was changed from v3.0.0 to v3.0.1.
This causes a build failure in nix.
This commit aims to fix that.
---
 pkgs/by-name/qt/qtscrcpy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qt/qtscrcpy/package.nix b/pkgs/by-name/qt/qtscrcpy/package.nix
index 55790a81a51f..3b93472102d7 100644
--- a/pkgs/by-name/qt/qtscrcpy/package.nix
+++ b/pkgs/by-name/qt/qtscrcpy/package.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation rec {
   pname = "qtscrcpy";
-  version = "3.0.0";
+  version = "3.0.1";
 
   src =
     (fetchFromGitHub {
       owner = "barry-ran";
       repo = "QtScrcpy";
-      rev = "refs/tags/v${version}";
-      hash = "sha256-RW+7aHcxFEO4H9SVKfAfuwY0IXwThxM29oVS5zhWbpY=";
+      tag = "v${version}";
+      hash = "sha256-uAWVPmULT2aK+XVZ8eAjCbP8TgDlBDTEvKs25yZktCI=";
       fetchSubmodules = true;
     }).overrideAttrs
       (_: {
