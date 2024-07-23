From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "wayland: don't propagate bin output"
Date: Tue, 23 Jul 2024 22:09:12 +0000
Message-ID: <329523.patch.0b29e62aa1af@nixpkgs.nixlore.dev>
In-Reply-To: <329523@nixpkgs.nixlore.dev>
References: <329523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329523/commits/0b29e62aa1af595290d59c9b046ee8158e4181e8
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3f15de5959114a7b7b793b2fc9568b6605eb069d.

As commented in
https://github.com/NixOS/nixpkgs/pull/328804#issuecomment-2245593645,
this broke quite some builds, and some of the interactions between
wayland and its `.pc` file are still uncertain. Revert for now, and
re-roll this later.
---
 pkgs/development/libraries/wayland/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
index 6a057a9847dd..5a78a5c993ef 100644
--- a/pkgs/development/libraries/wayland/default.nix
+++ b/pkgs/development/libraries/wayland/default.nix
@@ -55,9 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [ "out" "bin" "dev" ] ++ lib.optionals withDocumentation [ "doc" "man" ];
   separateDebugInfo = true;
-  # We don't want `bin` to be propagated, as it'd propagate wayland-scanner, which breaks cross.
-  # See https://github.com/NixOS/nixpkgs/pull/328804
-  propagatedBuildOutputs = [ "out" "dev" ];
 
   mesonFlags = [
     "-Ddocumentation=${lib.boolToString withDocumentation}"
