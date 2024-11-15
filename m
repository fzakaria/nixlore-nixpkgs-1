From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] joincap: refactor
Date: Fri, 15 Nov 2024 02:20:02 +0000
Message-ID: <356060.patch.a41a81b3fd92@nixpkgs.nixlore.dev>
In-Reply-To: <356060@nixpkgs.nixlore.dev>
References: <356060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356060/commits/a41a81b3fd924eb2344468faf2d5cd1fc79ced68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update changelog URL
---
 pkgs/by-name/jo/joincap/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/jo/joincap/package.nix b/pkgs/by-name/jo/joincap/package.nix
index 19d922b5d934..53bb4c0017d4 100644
--- a/pkgs/by-name/jo/joincap/package.nix
+++ b/pkgs/by-name/jo/joincap/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, libpcap
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  libpcap,
 }:
 
 buildGoModule rec {
@@ -11,15 +12,13 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "assafmo";
     repo = "joincap";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-HvqtAno26ZSggiXbQpkw5ghxCrmmLb5uDdeSQ2QVeq0=";
   };
 
   vendorHash = "sha256-pIu/f7hpSUJG5az7sV9tlXJfIjVT37bTV49kTkR80ek=";
 
-  buildInputs = [
-    libpcap
-  ];
+  buildInputs = [ libpcap ];
 
   ldflags = [
     "-s"
@@ -28,10 +27,10 @@ buildGoModule rec {
 
   meta = with lib; {
     description = "Merge multiple pcap files together, gracefully";
-    mainProgram = "joincap";
     homepage = "https://github.com/assafmo/joincap";
-    changelog = "https://github.com/assafmo/joincap/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/assafmo/joincap/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "joincap";
   };
 }
