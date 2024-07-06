From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pretalx: return to python 3.12
Date: Sat, 06 Jul 2024 13:32:46 +0000
Message-ID: <325047.patch.4c849ba5a941@nixpkgs.nixlore.dev>
In-Reply-To: <325047@nixpkgs.nixlore.dev>
References: <325047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325047/commits/4c849ba5a9417eff1a5ad9a89140155ca39947f0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretalx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index bbfd52c1ad24..6313a6748b8d 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -1,7 +1,7 @@
 { lib
 , buildNpmPackage
 , gettext
-, python311
+, python3
 , fetchFromGitHub
 , fetchpatch2
 , plugins ? [ ]
@@ -9,7 +9,7 @@
 }:
 
 let
-  python = python311.override {
+  python = python3.override {
     packageOverrides = final: prev: {
       django-bootstrap4 = prev.django-bootstrap4.overridePythonAttrs (oldAttrs: rec {
         version = "3.0.0";
