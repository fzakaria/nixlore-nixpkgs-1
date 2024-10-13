From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] justbuild: add tests.version test
Date: Sun, 13 Oct 2024 13:05:07 +0000
Message-ID: <348256.patch.9532fe8508fc@nixpkgs.nixlore.dev>
In-Reply-To: <348256@nixpkgs.nixlore.dev>
References: <348256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348256/commits/9532fe8508fc10772adb650b3b35d4780c36204d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/justbuild/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
index 89dc1b6f2d50..d80cff4e7800 100644
--- a/pkgs/by-name/ju/justbuild/package.nix
+++ b/pkgs/by-name/ju/justbuild/package.nix
@@ -23,6 +23,9 @@
 
   curl,
   libarchive,
+
+  testers,
+  justbuild,
 }:
 let
   stdenv = gccStdenv;
@@ -167,6 +170,14 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru = {
+    tests.version = testers.testVersion {
+      package = justbuild;
+      command = "just version";
+      version = builtins.replaceStrings [ "." ] [ "," ] version;
+    };
+  };
+
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Generic build tool";
