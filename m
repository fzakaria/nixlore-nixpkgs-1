From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] libunistring: fix build on darwin
Date: Fri, 12 Jul 2024 05:42:43 +0000
Message-ID: <326475.patch.19b834e17fc9@nixpkgs.nixlore.dev>
In-Reply-To: <326475@nixpkgs.nixlore.dev>
References: <326475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326475/commits/19b834e17fc9189ea94d02a6c4a63818c93d8528
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: DontEatOreo <57304299+DontEatOreo@users.noreply.github.com>
---
 pkgs/development/libraries/libunistring/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libunistring/default.nix b/pkgs/development/libraries/libunistring/default.nix
index f36e1554636c..8876c3292f90 100644
--- a/pkgs/development/libraries/libunistring/default.nix
+++ b/pkgs/development/libraries/libunistring/default.nix
@@ -4,6 +4,7 @@
   stdenv,
   libiconv,
   updateAutotoolsGnuConfigScriptsHook,
+  darwin
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -29,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
   propagatedBuildInputs = lib.optional (!stdenv.isLinux) libiconv;
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk_11_0.frameworks.CoreServices
+  ];
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
 
   configureFlags = [ "--with-libiconv-prefix=${libiconv}" ];
