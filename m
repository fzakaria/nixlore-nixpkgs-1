From: "A1ca7raz" <7345998+A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sierra-breeze-enhanced: 2.0.1 -> 2.1.0
Date: Thu, 27 Feb 2025 10:13:34 +0000
Message-ID: <385516.patch.0ea643d90d89@nixpkgs.nixlore.dev>
In-Reply-To: <385516@nixpkgs.nixlore.dev>
References: <385516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385516/commits/0ea643d90d895a2d5eb0ef6bde77be87e35dca56
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kwin-decorations/sierra-breeze-enhanced/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
index 4eaaabd1954c..a6857aa856f8 100644
--- a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
+++ b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
@@ -9,8 +9,8 @@
   useQt5 ? false,
 }:
 let
-  latestVersion = "2.0.1";
-  latestSha256 = "sha256-4KvOhQSYmHV/5TxyeK4f1uUmHK5uR5xXC2MfPTM96SM=";
+  latestVersion = "2.1.0";
+  latestSha256 = "sha256-Dzsl06FdCRGuBv2K5BmowCdaWQpYhe/U7aeQ0Q1T5Z4=";
 
   qt5Version = "1.3.3";
   qt5Sha256 = "sha256-zTUTsSzy4p0Y7RPOidCtxTjjyvPRyWSQCxA5sUzXcLc=";
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "kupiqu";
     repo = "SierraBreezeEnhanced";
-    rev = "V${version}";
+    rev = if version == "2.1.0" then "V.2.1.0" else "V${version}";
     sha256 = if useQt5 then qt5Sha256 else latestSha256;
   };
 
