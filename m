From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] asciinema-agg: nixfmt-rfc-style
Date: Tue, 17 Sep 2024 00:47:27 +0000
Message-ID: <342425.patch.4d6a12bc2edf@nixpkgs.nixlore.dev>
In-Reply-To: <342425@nixpkgs.nixlore.dev>
References: <342425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342425/commits/4d6a12bc2edfd33620a4ce77c91849aea30970e2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciinema-agg/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/as/asciinema-agg/package.nix b/pkgs/by-name/as/asciinema-agg/package.nix
index 71a401e6758b..332a32cde5f5 100644
--- a/pkgs/by-name/as/asciinema-agg/package.nix
+++ b/pkgs/by-name/as/asciinema-agg/package.nix
@@ -1,4 +1,10 @@
-{ lib, rustPlatform, fetchFromGitHub, stdenv, darwin }:
+{
+  lib,
+  darwin,
+  fetchFromGitHub,
+  rustPlatform,
+  stdenv,
+}:
 
 let
   inherit (darwin.apple_sdk.frameworks) Security;
@@ -21,9 +27,7 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    Security
-  ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
 
   strictDeps = true;
 
