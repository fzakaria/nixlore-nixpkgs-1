From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chars: add updateScript
Date: Sat, 24 Aug 2024 06:03:31 +0000
Message-ID: <336954.patch.18457266102f@nixpkgs.nixlore.dev>
In-Reply-To: <336954@nixpkgs.nixlore.dev>
References: <336954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336954/commits/18457266102f9170c05dda46f9f90665be29c832
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/tools/text/chars/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/text/chars/default.nix b/pkgs/tools/text/chars/default.nix
index 509953e8059b..e56f10c7406a 100644
--- a/pkgs/tools/text/chars/default.nix
+++ b/pkgs/tools/text/chars/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , rustPlatform
 , Security
+, nix-update-script
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,6 +20,10 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = lib.optionals stdenv.isDarwin [ Security ];
 
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  };
+
   meta = with lib; {
     description = "Commandline tool to display information about unicode characters";
     mainProgram = "chars";
