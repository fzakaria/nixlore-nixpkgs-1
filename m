From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fetchbower: Remove
Date: Wed, 26 Jun 2024 16:49:01 +0000
Message-ID: <322683.patch.c0b6bbd27e15@nixpkgs.nixlore.dev>
In-Reply-To: <322683@nixpkgs.nixlore.dev>
References: <322683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322683/commits/c0b6bbd27e15bfd82e581d48d016b880a4bbd4f2
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove fetchbower as part of the removal of bower from nixpkgs
---
 pkgs/build-support/fetchbower/default.nix | 28 -----------------------
 1 file changed, 28 deletions(-)
 delete mode 100644 pkgs/build-support/fetchbower/default.nix

diff --git a/pkgs/build-support/fetchbower/default.nix b/pkgs/build-support/fetchbower/default.nix
deleted file mode 100644
index fd971d431df8..000000000000
--- a/pkgs/build-support/fetchbower/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ stdenvNoCC, lib, bower2nix, cacert }:
-let
-  bowerVersion = version:
-    let
-      components = lib.splitString "#" version;
-      hash = lib.last components;
-      ver = if builtins.length components == 1 then (cleanName version) else hash;
-    in ver;
-
-  cleanName = name: lib.replaceStrings ["/" ":"] ["-" "-"] name;
-
-  fetchbower = name: version: target: outputHash: stdenvNoCC.mkDerivation {
-    name = "${cleanName name}-${bowerVersion version}";
-    buildCommand = ''
-      fetch-bower --quiet --out=$PWD/out "${name}" "${target}" "${version}"
-      # In some cases, the result of fetchBower is different depending
-      # on the output directory (e.g. if the bower package contains
-      # symlinks). So use a local output directory before copying to
-      # $out.
-      cp -R out $out
-    '';
-    outputHashMode = "recursive";
-    outputHashAlgo = "sha256";
-    inherit outputHash;
-    nativeBuildInputs = [ bower2nix cacert ];
-  };
-
-in fetchbower
