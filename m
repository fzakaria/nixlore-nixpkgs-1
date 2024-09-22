From: "itslychee" <itslychee@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/installer: Add comment for imports
Date: Sun, 22 Sep 2024 14:36:01 +0000
Message-ID: <343732.patch.8b7cf292cf6a@nixpkgs.nixlore.dev>
In-Reply-To: <343732@nixpkgs.nixlore.dev>
References: <343732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343732/commits/8b7cf292cf6af86d619abc42adf81e72c71dd04f
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beginners shouldn't be confusing the module system's special attribute `imports` with the primitive
import function, as they may be similar but different purposes, and they
should be provided a resource to get a better understanding of how NixOS
modules work.

This is an attempt to lessen the confusion between the module system and the language itself.
---
 nixos/modules/installer/tools/tools.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 0a01d6bb9b69..2eae661c7dc9 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -54,6 +54,11 @@ let
     { config, lib, pkgs, ... }:
 
     {
+      # A list of modules to include in the final configuration result, this file included! This should
+      # not be confused with the primitive `import` function provided by Nix itself!
+      #
+      # For more info see:
+      # https://nixos.org/manual/nixos/stable/#sec-writing-modules
       imports =
         [ # Include the results of the hardware scan.
           ./hardware-configuration.nix
