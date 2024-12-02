From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] darwin.ICU: add `stdenv` for compatibility with Tensorflow override
Date: Mon, 02 Dec 2024 00:40:13 +0000
Message-ID: <360922.patch.d8a222f4b5b8@nixpkgs.nixlore.dev>
In-Reply-To: <360922@nixpkgs.nixlore.dev>
References: <360922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360922/commits/d8a222f4b5b8cc358d4000809a8de63f272b26be
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix b/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
index 0cb5a3c2b2e2..ff9bab6c9cee 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
@@ -5,6 +5,7 @@
   fixDarwinDylibNames,
   mkAppleDerivation,
   python3,
+  stdenv, # Necessary for compatibility with python3Packages.tensorflow, which tries to override the stdenv
   testers,
 }:
 
