From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/50] azurite: migrate to new apple-sdk pattern
Date: Wed, 13 Nov 2024 01:03:04 +0000
Message-ID: <355564.patch.8b7c26d81ac6@nixpkgs.nixlore.dev>
In-Reply-To: <355564@nixpkgs.nixlore.dev>
References: <355564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355564/commits/8b7c26d81ac68110619275b910f89bba57203e7d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurite/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/az/azurite/package.nix b/pkgs/by-name/az/azurite/package.nix
index cb4a4bfecf74..6e1eed05e8e4 100644
--- a/pkgs/by-name/az/azurite/package.nix
+++ b/pkgs/by-name/az/azurite/package.nix
@@ -3,7 +3,6 @@
   buildNpmPackage,
   fetchFromGitHub,
   stdenv,
-  darwin,
   libsecret,
   pkg-config,
   python3,
@@ -27,14 +26,7 @@ buildNpmPackage rec {
     python3
   ];
   buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [ libsecret ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (
-      with darwin;
-      [
-        Security
-        apple_sdk.frameworks.AppKit
-      ]
-    );
+    lib.optionals stdenv.hostPlatform.isLinux [ libsecret ];
 
   meta = {
     description = "An open source Azure Storage API compatible server";
