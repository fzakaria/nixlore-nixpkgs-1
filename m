From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] Apply suggestions from code review
Date: Wed, 11 Sep 2024 19:55:55 +0000
Message-ID: <341239.patch.3d2755e0a57a@nixpkgs.nixlore.dev>
In-Reply-To: <341239@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239/commits/3d2755e0a57a286f3834a94e36b8e52a7955ab04
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 pkgs/by-name/ta/tacent/package.nix     | 3 ++-
 pkgs/by-name/ta/tacentview/package.nix | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tacent/package.nix b/pkgs/by-name/ta/tacent/package.nix
index 3a5d8da766ba..6218bdcd5069 100644
--- a/pkgs/by-name/ta/tacent/package.nix
+++ b/pkgs/by-name/ta/tacent/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "bluescan";
     repo = "tacent";
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-z8VuJS8OaVw5CeO/udvBEmcURKIy1oWVYUv6Ai8lTI8=";
   };
 
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
       containers, image loading/saving, image quantization/filtering, command-line parsing, etc.
     '';
     homepage = "https://github.com/bluescan/tacent";
+    changelog = "https://github.com/bluescan/tacent/releases/tag/v${version}";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ PopeRigby ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/ta/tacentview/package.nix b/pkgs/by-name/ta/tacentview/package.nix
index eb72b315e912..dc2ebb690f12 100644
--- a/pkgs/by-name/ta/tacentview/package.nix
+++ b/pkgs/by-name/ta/tacentview/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "bluescan";
     repo = "tacentview";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-d4A26p1hmkYEZ+h6kRbHHr4QmAc3PMe3qYdkeKIRGkU=";
   };
 
@@ -61,6 +61,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Image and texture viewer";
     homepage = "https://github.com/bluescan/tacentview";
+    changelog = "https://github.com/bluescan/tacentview/releases/tag/v${version}";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ PopeRigby ];
     mainProgram = "tacentview";
