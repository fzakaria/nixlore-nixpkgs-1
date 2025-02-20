From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmlive: 5.5.4 -> 5.5.7-unstable-2025-01-25
Date: Thu, 20 Feb 2025 20:06:08 +0000
Message-ID: <383748.patch.209af06ac76a@nixpkgs.nixlore.dev>
In-Reply-To: <383748@nixpkgs.nixlore.dev>
References: <383748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383748/commits/209af06ac76a6ff977a33b768a4efd42438a7724
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/THMonster/dmlive/compare/688ddda12ed70a7ad25ede63e948e1cba143a307...79b4d9430fca3ebb86c57ee506989f620ea68a21
---
 pkgs/by-name/dm/dmlive/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/dm/dmlive/package.nix b/pkgs/by-name/dm/dmlive/package.nix
index 3df691355b8e..2bdbb87d98df 100644
--- a/pkgs/by-name/dm/dmlive/package.nix
+++ b/pkgs/by-name/dm/dmlive/package.nix
@@ -10,21 +10,19 @@
   nodejs,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "dmlive";
-  version = "5.5.4";
+  version = "5.5.7-unstable-2025-01-25";
 
   src = fetchFromGitHub {
     owner = "THMonster";
-    repo = pname;
-    rev = "688ddda12ed70a7ad25ede63e948e1cba143a307"; # no tag
-    hash = "sha256-M7IZ2UzusWovyhigyUXasmSEz4J79gnFyivHVUqfUKg=";
+    repo = "dmlive";
+    rev = "79b4d9430fca3ebb86c57ee506989f620ea68a21"; # no tag
+    hash = "sha256-0DDKKd4IZj+3AyVMG4FXjCbvvMg5iDCiF1B6nB8n3lU=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-eHbnAOMWfGSVYrLqhfoZ4tXHy6GXKzB7sHN8ZQwE//0=";
-
-  OPENSSL_NO_VENDOR = true;
+  cargoHash = "sha256-UwKQivYZyXYADbwf4VA1h2y7YzpxefUgDYQG+NaLMwE=";
 
   nativeBuildInputs = [
     pkg-config
@@ -36,7 +34,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
-    wrapProgram "$out/bin/dmlive" --prefix PATH : "${
+    wrapProgram "$out/bin/dmlive" --suffix PATH : "${
       lib.makeBinPath [
         mpv
         ffmpeg
@@ -45,6 +43,8 @@ rustPlatform.buildRustPackage rec {
     }"
   '';
 
+  env.OPENSSL_NO_VENDOR = true;
+
   meta = {
     description = "Tool to play and record videos or live streams with danmaku";
     homepage = "https://github.com/THMonster/dmlive";
