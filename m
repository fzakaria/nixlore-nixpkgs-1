From: "Arthur Noel" <arthur@ischium.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash_unit: patch undeclared dependencies
Date: Sat, 02 Dec 2023 00:34:52 +0000
Message-ID: <271561.patch.b14998ec4192@nixpkgs.nixlore.dev>
In-Reply-To: <271561@nixpkgs.nixlore.dev>
References: <271561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271561/commits/b14998ec4192b154683925fa5255fef943c55bca
X-GitHub-Login: kingarrrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bash_unit/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/bash_unit/default.nix b/pkgs/tools/misc/bash_unit/default.nix
index 5857bea6251d..8fdabec35c82 100644
--- a/pkgs/tools/misc/bash_unit/default.nix
+++ b/pkgs/tools/misc/bash_unit/default.nix
@@ -1,5 +1,9 @@
 { fetchFromGitHub
-, lib, stdenv
+, lib
+, stdenv
+, coreutils
+, gnugrep
+, gnused
 }:
 
 stdenv.mkDerivation rec {
@@ -13,6 +17,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-c1C+uBo5PSH07VjulCxkmvfj7UYm6emdDAaN00uvAcg=";
   };
 
+  patchPhase = ''
+    substituteInPlace bash_unit \
+      --replace '"$(which cat)"' "${lib.getExe' coreutils "cat"}" \
+      --replace '"$(which rm)"' "${lib.getExe' coreutils "rm"}" \
+      --replace '"$(which shuf)"' "${lib.getExe' coreutils "shuf"}" \
+      --replace '"$(which sed)"' "${lib.getExe gnused}" \
+      --replace '"$(which grep)"' "${lib.getExe gnugrep}"
+  '';
+
   installPhase = ''
     mkdir -p $out/bin
     cp bash_unit $out/bin/
