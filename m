From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-serve: 0.2-e4675e3 -> unstable-2024-04-08
Date: Wed, 31 Jul 2024 08:58:34 +0000
Message-ID: <331230.patch.06880ef5872f@nixpkgs.nixlore.dev>
In-Reply-To: <331230@nixpkgs.nixlore.dev>
References: <331230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331230/commits/06880ef5872feee3f91cf6d90fa0ec83c4c5a0b8
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version in nixpkgs is from 2018, and there's been a lot of
fixes and features since then.

Passthru tests failed, as nix-serve seems to be shelling out to a
`nix-command` which needs an explicitly enabled since some Nix versions:

```
machine # [    5.920336] nix-serve-start[840]: error: experimental Nix feature 'nix-command' is disabled; use '--extra-experimental-features nix-command' to override
```

Rather than patching this, I fixed it by giving nix-serve a Nix binary
in $PATH that doesn't require that - while keeping the nix.perlBindings.

The passthru tests now succeed.
---
 .../package-management/nix-serve/default.nix      | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/package-management/nix-serve/default.nix b/pkgs/tools/package-management/nix-serve/default.nix
index 018fe9ffb89f..b18c400bc825 100644
--- a/pkgs/tools/package-management/nix-serve/default.nix
+++ b/pkgs/tools/package-management/nix-serve/default.nix
@@ -3,24 +3,21 @@
 , fetchFromGitHub
 , bzip2
 , nix
+, nixVersions
 , perl
 , makeWrapper
 , nixosTests
 }:
 
-let
-  rev = "e4675e38ab54942e351c7686e40fabec822120b9";
-  sha256 = "1wm24p6pkxl1d7hrvf4ph6mwzawvqi22c60z9xzndn5xfyr4v0yr";
-in
-
 stdenv.mkDerivation {
   pname = "nix-serve";
-  version = "0.2-${lib.substring 0 7 rev}";
+  version = "0.2.0-unstable-2024-04-08";
 
   src = fetchFromGitHub {
     owner = "edolstra";
     repo = "nix-serve";
-    inherit rev sha256;
+    rev = "4a12660e6fa8fce662c0a652280a3309fa822465";
+    hash = "sha256-N7MK+m7hP34ALPy2tKgfPmz+uj/pkbh1Wq771BMHAfI=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -31,8 +28,8 @@ stdenv.mkDerivation {
     install -Dm0755 nix-serve.psgi $out/libexec/nix-serve/nix-serve.psgi
 
     makeWrapper ${perl.withPackages(p: [ p.DBDSQLite p.Plack p.Starman nix.perl-bindings ])}/bin/starman $out/bin/nix-serve \
-                --prefix PATH : "${lib.makeBinPath [ bzip2 nix ]}" \
-                --add-flags $out/libexec/nix-serve/nix-serve.psgi
+      --prefix PATH : "${lib.makeBinPath [ bzip2 nixVersions.nix_2_3 ]}" \
+      --add-flags $out/libexec/nix-serve/nix-serve.psgi
   '';
 
   passthru.tests = {
