From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_protege-distribution:_5.5.0_=E2=86=92_5.6.3?=
Date: Thu, 23 Nov 2023 22:12:52 +0000
Message-ID: <269508.patch.ee42738a8865@nixpkgs.nixlore.dev>
In-Reply-To: <269508@nixpkgs.nixlore.dev>
References: <269508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269508/commits/ee42738a88653440682b052d08f1201de46d3a89
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:

- https://github.com/protegeproject/protege-distribution/releases/tag/protege-5.6.0
- https://github.com/protegeproject/protege-distribution/releases/tag/protege-5.6.1
- https://github.com/protegeproject/protege-distribution/releases/tag/protege-5.6.2
- https://github.com/protegeproject/protege-distribution/releases/tag/protege-5.6.3
---
 pkgs/development/web/protege-distribution/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/web/protege-distribution/default.nix b/pkgs/development/web/protege-distribution/default.nix
index a6ef66d06950..e66759657f3a 100644
--- a/pkgs/development/web/protege-distribution/default.nix
+++ b/pkgs/development/web/protege-distribution/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "protege-distribution";
-  version = "5.5.0";
+  version = "5.6.3";
 
   src = fetchurl {
-    url = "https://github.com/protegeproject/protege-distribution/releases/download/v${version}/Protege-${version}-platform-independent.zip";
-    sha256 = "092x22wyisdnhccx817mqq15sxqdfc7iz4whr4mbvzrd9di6ipjq";
+    url = "https://github.com/protegeproject/protege-distribution/releases/download/protege-${version}/Protege-${version}-platform-independent.zip";
+    hash = "sha256-cbCLlUmYQohS+Kpub8knLa4ONbUjufbZSoxxc2wG+SI=";
   };
 
   nativeBuildInputs = [ unzip copyDesktopItems iconConvTools ];
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
 
     # Move everything else under protege/
     mkdir $out/protege
-    mv {bin,bundles,conf,plugins} $out/protege
+    mv {bundles,conf,plugins} $out/protege
 
     runHook postInstall
   '';
