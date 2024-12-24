From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dust: unpin apple-sdk
Date: Tue, 24 Dec 2024 09:34:58 +0000
Message-ID: <367860.patch.0bf195b49d90@nixpkgs.nixlore.dev>
In-Reply-To: <367860@nixpkgs.nixlore.dev>
References: <367860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367860/commits/0bf195b49d90eb1da873705abb15024bc22cca9a
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dust/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/du/dust/package.nix b/pkgs/by-name/du/dust/package.nix
index b72ae5ef2eb3..556fed65a9c9 100644
--- a/pkgs/by-name/du/dust/package.nix
+++ b/pkgs/by-name/du/dust/package.nix
@@ -1,9 +1,7 @@
 {
-  stdenv,
   lib,
   fetchFromGitHub,
   rustPlatform,
-  apple-sdk_11,
   installShellFiles,
 }:
 
@@ -30,8 +28,6 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
-
   doCheck = false;
 
   postInstall = ''
