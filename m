From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] neovim: remove removeReferencesTo
Date: Tue, 26 Nov 2024 15:38:33 +0000
Message-ID: <359318.patch.0f6e04eb906f@nixpkgs.nixlore.dev>
In-Reply-To: <359318@nixpkgs.nixlore.dev>
References: <359318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359318/commits/0f6e04eb906fb47c2502000e1d42f84d9b91bbb0
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reverts 9305ed35ec7f38c6fed16e9d6d0dcd788f007b4d

After the merge of #359098 this workarround for ca-derivations
isn't needed anymore.

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index fb185d85f646..0818c6fb9d85 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  removeReferencesTo,
   cmake,
   gettext,
   msgpack-c,
@@ -163,7 +162,6 @@ stdenv.mkDerivation (
       cmake
       gettext
       pkg-config
-      removeReferencesTo
     ];
 
     # extra programs test via `make functionaltest`
@@ -189,9 +187,6 @@ stdenv.mkDerivation (
       sed -i src/nvim/po/CMakeLists.txt \
         -e "s|\$<TARGET_FILE:nvim|\${stdenv.hostPlatform.emulator buildPackages} &|g"
     '';
-    postInstall = ''
-      find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
-    '';
     # check that the above patching actually works
     outputChecks =
       let
