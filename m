From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-typeracer: 2.1.3 -> 2.1.5
Date: Sun, 03 Nov 2024 21:17:06 +0000
Message-ID: <353503.patch.713e0ff3c5dc@nixpkgs.nixlore.dev>
In-Reply-To: <353503@nixpkgs.nixlore.dev>
References: <353503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353503/commits/713e0ff3c5dcce0b47a74d08e5965bdba40258d8
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/terminal-typeracer/default.nix       | 40 ++++++++++++-------
 1 file changed, 25 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/misc/terminal-typeracer/default.nix b/pkgs/applications/misc/terminal-typeracer/default.nix
index ec2cda0c164c..43ac338f3187 100644
--- a/pkgs/applications/misc/terminal-typeracer/default.nix
+++ b/pkgs/applications/misc/terminal-typeracer/default.nix
@@ -1,34 +1,44 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, rustPlatform
-, pkg-config
-, libgit2
-, openssl
-, sqlite
-, libiconv
-, Security
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  rustPlatform,
+  pkg-config,
+  # libgit2,
+  openssl,
+  sqlite,
+  libiconv,
+  Security,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "terminal-typeracer";
-  version = "2.1.3";
+  version = "2.1.5";
 
   src = fetchFromGitLab {
     owner = "ttyperacer";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-S3OW6KihRd6ReTWUXRb1OWC7+YoxehjFRBxcnJVgImU=";
+    hash = "sha256-7LKpOO+PVGGtFJh1dZW/n/zovTxxZbb2VQwzgmjZhIY=";
   };
 
-  cargoHash = "sha256-OwbFIbKB/arj+3gq2tfEq8yTKSUPBQNYJNzrWvDv4A4=";
+  cargoHash = "sha256-SpuZk/o25UpZcgRp4UueexAqvtRgzCN7JYW5Yj9w+0U=";
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ libgit2 openssl sqlite ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv Security ];
+  buildInputs =
+    [
+      openssl
+      sqlite
+      # libgit2
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libiconv
+      Security
+    ];
 
   OPENSSL_NO_VENDOR = 1;
-  LIBGIT2_NO_VENDOR = 1;
+  LIBGIT2_NO_VENDOR = 0; # FIXME
 
   meta = with lib; {
     description = "Open source terminal based version of Typeracer written in rust";
