From: "Tim Brooks" <brooks@skoorb.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iozone: 3.506 -> 3.507
Date: Mon, 10 Mar 2025 10:06:29 +0000
Message-ID: <388653.patch.5b8dfab0f2e0@nixpkgs.nixlore.dev>
In-Reply-To: <388653@nixpkgs.nixlore.dev>
References: <388653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388653/commits/5b8dfab0f2e026518f294b2661bb17c67aa917e1
X-GitHub-Login: brookst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iozone/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/io/iozone/package.nix b/pkgs/by-name/io/iozone/package.nix
index 9820881d4c46..c0f95bfed150 100644
--- a/pkgs/by-name/io/iozone/package.nix
+++ b/pkgs/by-name/io/iozone/package.nix
@@ -21,11 +21,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "iozone";
-  version = "3.506";
+  version = "3.507";
 
   src = fetchurl {
     url = "http://www.iozone.org/src/current/iozone${lib.replaceStrings [ "." ] [ "_" ] version}.tar";
-    hash = "sha256-EUzlwHGHO5ose6bnPQXV735mVkOSrL/NwLMmHbEPy+c=";
+    hash = "sha256-HoCHraBW9dgBjuC8dmhtQW/CJR7QMDgFXb0K940eXOM=";
   };
 
   license = fetchurl {
@@ -38,7 +38,10 @@ stdenv.mkDerivation rec {
 
   buildFlags = target;
 
-  enableParallelBuilding = true;
+  # The makefile doesn't define a rule for e.g. libbif.o
+  # Make will try to evaluate implicit built-in rules for these outputs if building in parallel
+  # Build in serial so that the main rule builds everything before the implicit ones are attempted
+  enableParallelBuilding = false;
 
   installPhase = ''
     mkdir -p $out/{bin,share/doc,libexec,share/man/man1}
