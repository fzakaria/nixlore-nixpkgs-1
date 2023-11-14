From: =?utf-8?q?Andreas_St=C3=BChrk?= <andy@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] po4a: Use absolute path to perl
Date: Tue, 14 Nov 2023 22:44:17 +0000
Message-ID: <267546.patch.c65403bc04d9@nixpkgs.nixlore.dev>
In-Reply-To: <267546@nixpkgs.nixlore.dev>
References: <267546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267546/commits/c65403bc04d95745b3d9f851884653da37f531a7
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes an issue under Darwin where perl cannot be found
---
 pkgs/development/perl-modules/Po4a/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/perl-modules/Po4a/default.nix b/pkgs/development/perl-modules/Po4a/default.nix
index 38569204f5a8..4f4c08cffdf6 100644
--- a/pkgs/development/perl-modules/Po4a/default.nix
+++ b/pkgs/development/perl-modules/Po4a/default.nix
@@ -57,6 +57,7 @@ buildPerlPackage rec {
     ./Build install
     for f in $out/bin/*; do
       substituteInPlace $f --replace "#! /usr/bin/env perl" "#!${perl}/bin/perl"
+      substituteInPlace $f --replace "exec perl" "exec ${perl}/bin/perl"
     done
   '';
   meta = {
