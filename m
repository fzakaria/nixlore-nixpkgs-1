From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter.passthru.updateScript: add quotes in nix template
Date: Sun, 28 Jan 2024 17:43:12 +0000
Message-ID: <284583.patch.93fabf6000c7@nixpkgs.nixlore.dev>
In-Reply-To: <284583@nixpkgs.nixlore.dev>
References: <284583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284583/commits/93fabf6000c7d9c17fbdaf0b0dec0edbe30ad6eb
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds quotes to the template strings in the nix file, which makes
static analyzers happy. Otherwise, the unquoted template strings would
be regarded as a syntax error. In particular, this causes rnix to error
out when parsing nixpkgs, and affects downstream document generators
such as manix.
---
 pkgs/development/compilers/flutter/update/get-pubspec-lock.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix b/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix
index ff72046bcecb..67c3c0228a07 100644
--- a/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix
+++ b/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix
@@ -9,7 +9,7 @@ let
 in
 stdenv.mkDerivation {
   name = "pubspec-lock";
-  src = @flutter_src@;
+  src = /. + "@flutter_src@"; # a store path
 
   nativeBuildInputs = [ dart ];
 
