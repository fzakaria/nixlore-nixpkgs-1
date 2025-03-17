From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manta: drop
Date: Mon, 17 Mar 2025 20:40:41 +0000
Message-ID: <390757.patch.6b6898224f75@nixpkgs.nixlore.dev>
In-Reply-To: <390757@nixpkgs.nixlore.dev>
References: <390757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390757/commits/6b6898224f752ba6a36cc5582dfd20d231372a47
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

manta depends on Python 2.6+, and does not support Python 3.
Upstream archived development on Jul 17 2023.
---
 pkgs/by-name/ma/manta/package.nix | 37 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/ma/manta/package.nix

diff --git a/pkgs/by-name/ma/manta/package.nix b/pkgs/by-name/ma/manta/package.nix
deleted file mode 100644
index c2b3b5ff542d..000000000000
--- a/pkgs/by-name/ma/manta/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, zlib, python2 }:
-
-stdenv.mkDerivation rec {
-  pname = "manta";
-  version = "1.6.0";
-
-  src = fetchFromGitHub {
-    owner = "Illumina";
-    repo = "manta";
-    rev = "v${version}";
-    sha256 = "1711xkcw8rpw9xv3bbm7v1aryjz4r341rkq5255192dg38sgq7w2";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ zlib python2 ];
-  postFixup = ''
-    sed -i 's|/usr/bin/env python2|${python2.interpreter}|' $out/lib/python/makeRunScript.py
-    sed -i 's|/usr/bin/env python|${python2.interpreter}|' $out/lib/python/pyflow/pyflow.py
-    sed -i 's|/bin/bash|${stdenv.shell}|' $out/lib/python/pyflow/pyflowTaskWrapper.py
-  '';
-  doInstallCheck = true;
-  installCheckPhase = ''
-    rm $out/lib/python/**/*.pyc
-    PYTHONPATH=$out/lib/python:$PYTHONPATH python -c 'import makeRunScript'
-    PYTHONPATH=$out/lib/python/pyflow:$PYTHONPATH python -c 'import pyflowTaskWrapper; import pyflow'
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=array-bounds";
-
-  meta = with lib; {
-    description = "Structural variant caller";
-    license = licenses.gpl3;
-    homepage = "https://github.com/Illumina/manta";
-    maintainers = with maintainers; [ jbedo ];
-    platforms =  platforms.x86_64;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 06c976b74e57..b94ab85d9125 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -939,6 +939,7 @@ mapAliases {
   mariadb-client = hiPrio mariadb.client; #added 2019.07.28
   maligned = throw "maligned was deprecated upstream in favor of x/tools/go/analysis/passes/fieldalignment"; # Added 20204-08-24
   manicode = throw "manicode has been renamed to codebuff"; # Added 2024-12-10
+  manta = throw "manta does not support python3, and development has been abandoned upstream"; # Added 2025-03-17
   marwaita-manjaro = lib.warnOnInstantiate "marwaita-manjaro has been renamed to marwaita-teal" marwaita-teal; # Added 2024-07-08
   marwaita-peppermint = lib.warnOnInstantiate "marwaita-peppermint has been renamed to marwaita-red" marwaita-red; # Added 2024-07-01
   marwaita-ubuntu = lib.warnOnInstantiate "marwaita-ubuntu has been renamed to marwaita-orange" marwaita-orange; # Added 2024-07-08
