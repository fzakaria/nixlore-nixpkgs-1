From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python312Packages.rq: disable failing test"
Date: Fri, 26 Apr 2024 20:11:04 +0000
Message-ID: <307050.patch.685c97d4ccc5@nixpkgs.nixlore.dev>
In-Reply-To: <307050@nixpkgs.nixlore.dev>
References: <307050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307050/commits/685c97d4ccc5008b639249586cd4d3ee225ddca6
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 68a17d0de410ed5643660a460ed91499126fb3b0.

It was also committed in cb7133f6f323a6b040f5497c90723cd74ab69452 and is
causing evaluation failures on `staging`.
---
 pkgs/development/python-modules/rq/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index debc25f0d51d..7eb455a6dc82 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -66,11 +66,6 @@ buildPythonPackage rec {
     "rq"
   ];
 
-  disabledTests = [
-    # AttributeError
-    "test_clean_large_registry"
-  ];
-
   meta = with lib; {
     description = "Library for creating background jobs and processing them";
     homepage = "https://github.com/nvie/rq/";
