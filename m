From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/76] python311Packages.afdko: fix tests due to new year
Date: Fri, 26 Jan 2024 16:19:22 +0000
Message-ID: <284049.patch.72b445072a3a@nixpkgs.nixlore.dev>
In-Reply-To: <284049@nixpkgs.nixlore.dev>
References: <284049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284049/commits/72b445072a3ae6a8fa8d79d302135e62660fcb00
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(partial cherry pick from commit
9dbb6cc654601658c33773206382f2db008a056a)
---
 pkgs/development/python-modules/afdko/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index 556261277ea0..398200eb593d 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -64,6 +64,11 @@ buildPythonPackage rec {
     ./use-dynamic-system-antlr4-runtime.patch
   ];
 
+  # Happy new year
+  postPatch = ''
+    substituteInPlace tests/tx_data/expected_output/alt-missing-glif.pfb --replace 2023 2024
+  '';
+
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang (toString [
     "-Wno-error=incompatible-function-pointer-types"
     "-Wno-error=int-conversion"
