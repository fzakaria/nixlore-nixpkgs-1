From: "Xinyang Chen" <chenxinyang99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make dafny use version of z3 specified in install instruction
Date: Sun, 04 May 2025 05:03:24 +0000
Message-ID: <404049.patch.e429f03af8b1@nixpkgs.nixlore.dev>
In-Reply-To: <404049@nixpkgs.nixlore.dev>
References: <404049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404049/commits/e429f03af8b1cb4a6da5b38d01b67cbbc87a2057
X-GitHub-Login: Alan-Chen99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dafny/package.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/dafny/package.nix b/pkgs/by-name/da/dafny/package.nix
index 9484b7aadf7f..fbe5f5d21f23 100644
--- a/pkgs/by-name/da/dafny/package.nix
+++ b/pkgs/by-name/da/dafny/package.nix
@@ -6,9 +6,10 @@
   dafny,
   writeScript,
   jdk11,
-  z3,
+  z3_4_14,
   dotnetCorePackages,
-}:
+  ...
+}@args:
 
 let
   examples = fetchFromGitHub {
@@ -18,6 +19,21 @@ let
     hash = "sha256-Ng5wve/4gQr/2hsFWUFFcTL3K2xH7dP9w8IrmvWMKyg=";
   };
 
+  dafnyZ3Version = "4.12.1";
+  dafnyZ3 =
+    if args ? "z3" then
+      args.z3
+    else
+      z3_4_14.overrideAttrs (final: {
+        version = dafnyZ3Version;
+        src = fetchFromGitHub {
+          owner = "Z3Prover";
+          repo = "z3";
+          rev = "z3-${dafnyZ3Version}";
+          hash = "sha256-7cuUf29TMpX62PwO1ab3ZuzmzlcrRjTKB1CyXnYgYus=";
+        };
+      });
+
   tests = {
     verify = runCommand "dafny-test" { } ''
       mkdir $out
@@ -83,7 +99,7 @@ buildDotnetModule rec {
   executables = [ "Dafny" ];
 
   # Help Dafny find z3
-  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ z3 ]}" ];
+  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ dafnyZ3 ]}" ];
 
   postFixup = ''
     ln -s "$out/bin/Dafny" "$out/bin/dafny" || true
