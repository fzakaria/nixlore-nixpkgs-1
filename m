From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neverest: try to fix darwin build
Date: Sun, 12 May 2024 19:21:50 +0000
Message-ID: <311148.patch.c690f5a7776f@nixpkgs.nixlore.dev>
In-Reply-To: <311148@nixpkgs.nixlore.dev>
References: <311148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311148/commits/c690f5a7776fbfa790245403e712bcadcd798d03
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neverest/package.nix | 6 +++++-
 pkgs/top-level/all-packages.nix      | 2 ++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neverest/package.nix b/pkgs/by-name/ne/neverest/package.nix
index 04e68b52841f..29df7b4b132d 100644
--- a/pkgs/by-name/ne/neverest/package.nix
+++ b/pkgs/by-name/ne/neverest/package.nix
@@ -34,7 +34,11 @@ rustPlatform.buildRustPackage rec {
     ++ lib.optional (installManPages || installShellCompletions) installShellFiles;
 
   buildInputs = [ ]
-    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ AppKit Cocoa Security ])
+  ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk_11_0.frameworks; [
+    AppKit
+    Cocoa
+    Security
+  ])
     ++ lib.optional (builtins.elem "notmuch" buildFeatures) notmuch;
 
   # TODO: unit tests temporarily broken, remove this line for the next
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b406a5a718bf..a84e7a1e876d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37051,6 +37051,8 @@ with pkgs;
 
   neverball = callPackage ../games/neverball { };
 
+  neverest = darwin.apple_sdk_11_0.callPackage ../by-name/ne/neverest/package.nix { };
+
   nexuiz = callPackage ../games/nexuiz { };
 
   nile = python3Packages.callPackage ../games/nile { };
