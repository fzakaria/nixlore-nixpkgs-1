From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] janet: add passthru.updateScript
Date: Sun, 15 Oct 2023 03:05:10 +0000
Message-ID: <261147.patch.40ee8349089b@nixpkgs.nixlore.dev>
In-Reply-To: <261147@nixpkgs.nixlore.dev>
References: <261147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261147/commits/40ee8349089b9a4cc2f4be8a3be79038c6664203
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch written by lucasew in
https://github.com/NixOS/nixpkgs/pull/261147#issuecomment-1763252690

Co-authored-by: lucasew <lucas59356@gmail.com>
Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/development/interpreters/janet/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
index b6872157446b..e46a2330d14b 100644
--- a/pkgs/development/interpreters/janet/default.nix
+++ b/pkgs/development/interpreters/janet/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja }:
+{ lib, stdenv, fetchFromGitHub, meson, ninja, nix-update-script }:
 
 stdenv.mkDerivation rec {
   pname = "janet";
@@ -29,6 +29,8 @@ stdenv.mkDerivation rec {
     $out/bin/janet -e '(+ 1 2 3)'
   '';
 
+  passthru.updateScript = nix-update-script {};
+
   meta = with lib; {
     description = "Janet programming language";
     homepage = "https://janet-lang.org/";
