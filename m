From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 89/89] srcOnly: switch to stdenvNoCC
Date: Thu, 26 Sep 2024 17:48:06 +0000
Message-ID: <344699.patch.b49e3778afd7@nixpkgs.nixlore.dev>
In-Reply-To: <344699@nixpkgs.nixlore.dev>
References: <344699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344699/commits/b49e3778afd7827f06a2d19c99599c1a645976b4
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/src-only/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
index 46650060dbf0..e52dffa1e6a8 100644
--- a/pkgs/build-support/src-only/default.nix
+++ b/pkgs/build-support/src-only/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv }:
+{ lib, stdenvNoCC }:
 
 # srcOnly is a utility builder that only fetches and unpacks the given `src`,
 # and optionally patching with `patches` or adding build inputs.
@@ -12,7 +12,7 @@ attrs:
 let
   args = attrs.drvAttrs or attrs;
   name = args.name or "${args.pname}-${args.version}";
-  drv = stdenv.mkDerivation (
+  drv = stdenvNoCC.mkDerivation (
     args
     // {
       name = "${name}-source";
