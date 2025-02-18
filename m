From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Revert "darwin.ICU: add `stdenv` for compatibility with Tensorflow override"
Date: Tue, 18 Feb 2025 17:02:29 +0000
Message-ID: <383155.patch.7cc771f350a0@nixpkgs.nixlore.dev>
In-Reply-To: <383155@nixpkgs.nixlore.dev>
References: <383155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383155/commits/7cc771f350a08c796a90105c8258d9425a150a83
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d8a222f4b5b8cc358d4000809a8de63f272b26be.
---
 pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix b/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
index 134002567ecd..c2a326c99ba9 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
@@ -5,7 +5,6 @@
   fixDarwinDylibNames,
   mkAppleDerivation,
   python3,
-  stdenv, # Necessary for compatibility with python3Packages.tensorflow, which tries to override the stdenv
   testers,
 }:
 
