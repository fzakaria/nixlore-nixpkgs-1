From: "mg95" <66237187+themg95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add aarch64-linux support for spotube
Date: Fri, 27 Sep 2024 08:34:51 +0000
Message-ID: <344837.patch.41ee297d809e@nixpkgs.nixlore.dev>
In-Reply-To: <344837@nixpkgs.nixlore.dev>
References: <344837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344837/commits/41ee297d809edb46dad8c26e075028b8965e6258
X-GitHub-Login: themg95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotube/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
index 89b6a84b5174..1876e5cd9d07 100644
--- a/pkgs/by-name/sp/spotube/package.nix
+++ b/pkgs/by-name/sp/spotube/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  system,
 
   autoPatchelfHook,
   dpkg,
@@ -38,6 +39,7 @@ let
     maintainers = with lib.maintainers; [ tomasajt ];
     platforms = [
       "x86_64-linux"
+      "aarch64-linux"
       "x86_64-darwin"
       "aarch64-darwin"
     ];
@@ -75,12 +77,19 @@ let
     '';
   };
 
+  arch = if system == "x86_64-linux" then "x86_64" else "aarch64";
+  hash =
+    if system == "x86_64-linux" then
+      "sha256-R/yHXx29T/7NNc1L1AmevzXp1k98qnmvOEd3cfSlJuA="
+    else
+      "sha256-s7wrt/7whAvaF0m15bxqhd6g8I7E+tRYLJYrHpTaiwc=";
+
   linux = stdenv.mkDerivation {
     inherit pname version meta;
 
     src = fetchArtifact {
-      filename = "Spotube-linux-x86_64.deb";
-      hash = "sha256-R/yHXx29T/7NNc1L1AmevzXp1k98qnmvOEd3cfSlJuA=";
+      filename = "Spotube-linux-${arch}.deb";
+      inherit hash;
     };
 
     nativeBuildInputs = [
