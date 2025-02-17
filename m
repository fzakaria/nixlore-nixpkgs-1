From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.blosc2: torch is no used when testing wheels
Date: Mon, 17 Feb 2025 22:26:18 +0000
Message-ID: <382961.patch.7cdab27d09af@nixpkgs.nixlore.dev>
In-Reply-To: <382961@nixpkgs.nixlore.dev>
References: <382961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382961/commits/7cdab27d09af5f92852afdaa74ba201c86a99782
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/omaech/python-blosc2/commit/1b695da7ef53d7a72c8267866b284b175021b34c
---
 pkgs/development/python-modules/blosc2/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/blosc2/default.nix b/pkgs/development/python-modules/blosc2/default.nix
index 906127d9bb94..611303a52016 100644
--- a/pkgs/development/python-modules/blosc2/default.nix
+++ b/pkgs/development/python-modules/blosc2/default.nix
@@ -24,7 +24,6 @@
   # tests
   psutil,
   pytestCheckHook,
-  torch,
 }:
 
 buildPythonPackage rec {
@@ -69,7 +68,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     psutil
     pytestCheckHook
-    torch
   ];
 
   disabledTests = [
