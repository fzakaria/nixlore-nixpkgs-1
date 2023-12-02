From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/40] vtable-dumper: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:52:11 +0000
Message-ID: <271568.patch.ec0e0bcca76f@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/ec0e0bcca76f249a3b5ac2e162e828caf2491342
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See nixos/nixpkgs#271473
---
 pkgs/development/tools/misc/vtable-dumper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/vtable-dumper/default.nix b/pkgs/development/tools/misc/vtable-dumper/default.nix
index 1bd59aa9944a..6807a3b32723 100644
--- a/pkgs/development/tools/misc/vtable-dumper/default.nix
+++ b/pkgs/development/tools/misc/vtable-dumper/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, libelf }:
+{ lib, stdenv, fetchFromGitHub, elfutils }:
 
 stdenv.mkDerivation rec {
   pname = "vtable-dumper";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "0sl7lnjr2l4c2f7qaazvpwpzsp4gckkvccfam88wcq9f7j9xxbyp";
   };
 
-  buildInputs = [ libelf ];
+  buildInputs = [ elfutils ];
   makeFlags = [ "prefix=$(out)" ];
 
   meta = with lib; {
