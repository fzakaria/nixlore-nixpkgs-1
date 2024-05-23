From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcs: 5.27.0 -> 5.28.1
Date: Thu, 23 May 2024 09:51:53 +0000
Message-ID: <313945.patch.de222fd16b11@nixpkgs.nixlore.dev>
In-Reply-To: <313945@nixpkgs.nixlore.dev>
References: <313945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313945/commits/de222fd16b116e65dfd742698de88c6aee1f67cc
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcs/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
index 20c52faeb4e6..c8e3b52f0a50 100644
--- a/pkgs/by-name/gc/gcs/package.nix
+++ b/pkgs/by-name/gc/gcs/package.nix
@@ -18,11 +18,12 @@
   freetype,
   stdenv,
   darwin,
+  nix-update-script,
 }:
 
 buildGoModule rec {
   pname = "gcs";
-  version = "5.27.0";
+  version = "5.28.1";
 
   src = fetchFromGitHub {
     owner = "richardwilkes";
@@ -43,7 +44,7 @@ buildGoModule rec {
       . refresh-pdf.js.sh
     '';
 
-    hash = "sha256-QVkyemBQ7RrV3dpP3n7Pg0XljdxWtCphZIj2T77nKtU=";
+    hash = "sha256-ArJ+GveG2Y1PYeCuIFJoQ3eVyqvAi4HEeAEd4X03yu4=";
   };
 
   modPostBuild = ''
@@ -51,14 +52,14 @@ buildGoModule rec {
     sed -i 's|-lmupdf[^ ]* |-lmupdf |g' vendor/github.com/richardwilkes/pdf/pdf.go
   '';
 
-  vendorHash = "sha256-+vCc1g5noAl/iwEYhNZJYPiScKqKGKlsuruoUO/4tiU=";
+  vendorHash = "sha256-EmAGkQ+GHzVbSq/nPu0awL79jRmZuMHheBWwanfEgGI=";
 
   frontend = buildNpmPackage {
     name = "${pname}-${version}-frontend";
 
     inherit src;
     sourceRoot = "${src.name}/server/frontend";
-    npmDepsHash = "sha256-VWTJg/pluRYVVBDiJ+t2uhyodRuIFfHpzCZMte1krDM=";
+    npmDepsHash = "sha256-LqOH3jhp4Mx7JGYSjF29kVUny3xNn7oX0qCYi79SH4w=";
 
     installPhase = ''
       runHook preInstall
