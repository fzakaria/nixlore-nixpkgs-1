From: =?utf-8?q?VESSE_L=C3=A9o?= <leovesse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add ciflire
Date: Wed, 12 Mar 2025 08:19:03 +0000
Message-ID: <389162.patch.3e1c7a9f0ef5@nixpkgs.nixlore.dev>
In-Reply-To: <389162@nixpkgs.nixlore.dev>
References: <389162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389162/commits/3e1c7a9f0ef5dab4de45df8bbc6921afe3b41f4e
X-GitHub-Login: Ciflire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix: fileformat

fix: failure on format

fix: githubId type

fix: after squash
---
 maintainers/maintainer-list.nix    | 6 ++++++
 pkgs/by-name/tl/tlafmt/package.nix | 9 ++++-----
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 78f712b38133..85034827b0f4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4349,6 +4349,12 @@
     github = "ciferkey";
     githubId = 101422;
   };
+  ciflire = {
+    name = "Léo Vesse";
+    email = "leovesse@gmail.com";
+    github = "Ciflire";
+    githubId = 39668077;
+  };
   cig0 = {
     name = "Martín Cigorraga";
     email = "cig0.github@gmail.com";
diff --git a/pkgs/by-name/tl/tlafmt/package.nix b/pkgs/by-name/tl/tlafmt/package.nix
index 8a18c4ae4789..f7d5ee71a8b1 100644
--- a/pkgs/by-name/tl/tlafmt/package.nix
+++ b/pkgs/by-name/tl/tlafmt/package.nix
@@ -18,12 +18,11 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-765tp4wUh7G92vaoViufo6Kk2c/w2d1XjZ3aN5UUAv0=";
 
-  meta = with lib; {
-    description = "A formatter for TLA+ specs";
+  meta = {
+    description = "Formatter for TLA+ specs";
     homepage = "https://github.com/domodwyer/tlafmt";
-    license = licenses.apsl20;
-    maintainers = with maintainers; [ ciflire ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ciflire ];
     mainProgram = "tlafmt";
   };
 }
-
