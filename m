From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.fontbakery: add meta.mainProgram
Date: Tue, 11 Mar 2025 03:20:41 +0000
Message-ID: <388876.patch.30d744254057@nixpkgs.nixlore.dev>
In-Reply-To: <388876@nixpkgs.nixlore.dev>
References: <388876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388876/commits/30d7442540573409e5cc09a4eebc8588f19adec7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fontbakery/default.nix        |  1 +
 .../python-modules/fontbakery/tests.nix          | 16 ++++++++++------
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/fontbakery/default.nix b/pkgs/development/python-modules/fontbakery/default.nix
index e61584b68d81..8f91bbde8e71 100644
--- a/pkgs/development/python-modules/fontbakery/default.nix
+++ b/pkgs/development/python-modules/fontbakery/default.nix
@@ -157,6 +157,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/googlefonts/fontbakery";
     changelog = "https://github.com/fonttools/fontbakery/blob/v${version}/CHANGELOG.md";
     license = licenses.asl20;
+    mainProgram = "fontbakery";
     maintainers = with maintainers; [ danc86 ];
   };
 }
diff --git a/pkgs/development/python-modules/fontbakery/tests.nix b/pkgs/development/python-modules/fontbakery/tests.nix
index 5fdebb6f3aa8..5b9a5fac9c55 100644
--- a/pkgs/development/python-modules/fontbakery/tests.nix
+++ b/pkgs/development/python-modules/fontbakery/tests.nix
@@ -1,17 +1,21 @@
-{ runCommand, fontbakery }:
+{
+  fontbakery,
+  lib,
+  runCommand,
+}:
 
 let
-  inherit (fontbakery) pname version src;
+  inherit (fontbakery) version src;
 in
 
-runCommand "${pname}-tests" { meta.timeout = 5; } ''
+runCommand "fontbakery-tests" { meta.timeout = 5; } ''
   # Check the version matches what we packaged.
-  ${fontbakery}/bin/fontbakery --version | grep -q "${version}"
+  ${lib.getExe fontbakery} --version | grep -q "${version}"
 
   # Unpack src to get some test fonts.
-  tar -xzf ${src} --strip-components=1 ${pname}-${version}/data/test
+  tar -xzf ${src} --strip-components=1 fontbakery-${version}/data/test
 
   # Run some font checks.
-  ${fontbakery}/bin/fontbakery check-ufo --no-progress --no-colors data/test/test.ufo >>$out
+  ${lib.getExe fontbakery} check-ufo --no-progress --no-colors data/test/test.ufo >>$out
   # TODO add more
 ''
