From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sat, 20 Apr 2024 14:26:37 +0000
Message-ID: <287565.rc1573302080@nixpkgs.nixlore.dev>
In-Reply-To: <287565.rc1485191492@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.rc1485191492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1573302080
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pingvin-share/default.nix b/pkgs/servers/pingvin-share/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +let
> +  version = "0.22.0";
> +  src = fetchFromGitHub {
> +    owner = "stonith404";
> +    repo = "pingvin-share";
> +    rev = "v${version}";
> +    hash = "sha256-vQUn2yRelj4j9q5Rkqz305b7Vedv3CSpOh5HMwhWJxs=";

@SuperSandro2000 is this a blocker? I'd like to help move this forward because I think it's a well made package.

Would something like this be ok? 

```
diff --git a/pkgs/servers/pingvin-share/backend.nix b/pkgs/servers/pingvin-share/backend.nix
index ef8efd7354bd..c6ffaad1c9ca 100644
--- a/pkgs/servers/pingvin-share/backend.nix
+++ b/pkgs/servers/pingvin-share/backend.nix
@@ -1,21 +1,27 @@
 { lib
+, fetchFromGitHub
 , buildNpmPackage
 , vips
 , pkg-config
 , nodePackages
-, src
-, version
 }:
 
 let
   prisma = nodePackages.prisma;
 in
 
-buildNpmPackage {
+buildNpmPackage rec {
   pname = "pingvin-share-backend";
-  inherit version;
+  version = "0.22.2";
 
-  src = "${src}/backend";
+  src = fetchFromGitHub {
+    owner = "stonith404";
+    repo = "pingvin-share";
+    rev = "v${version}";
+    hash = "sha256-OR+5AN3LYA4D+xY3KO8BloDqflBlB+ZNSIcXKEOYiL0=";
+  };
+
+  sourceRoot = "source/backend";
 
   npmInstallFlags = [ "--build-from-source" ];
   installPhase = ''
diff --git a/pkgs/servers/pingvin-share/default.nix b/pkgs/servers/pingvin-share/default.nix
index b178bdd977c0..f1395908a222 100644
--- a/pkgs/servers/pingvin-share/default.nix
+++ b/pkgs/servers/pingvin-share/default.nix
@@ -1,23 +1,12 @@
 { callPackage
-, fetchFromGitHub
 , recurseIntoAttrs
 , nixosTests
 }:
 
-let
-  version = "0.22.2";
-  src = fetchFromGitHub {
-    owner = "stonith404";
-    repo = "pingvin-share";
-    rev = "v${version}";
-    hash = "sha256-OR+5AN3LYA4D+xY3KO8BloDqflBlB+ZNSIcXKEOYiL0=";
-  };
-in
-
-recurseIntoAttrs {
-  backend = callPackage ./backend.nix { inherit src version; };
+recurseIntoAttrs rec {
+  backend = callPackage ./backend.nix { };
 
-  frontend = callPackage ./frontend.nix { inherit src version; };
+  frontend = callPackage ./frontend.nix { inherit (backend) src version; };
 
   passthru.tests = {
     pingvin-share = nixosTests.pingvin-share;
diff --git a/pkgs/servers/pingvin-share/frontend.nix b/pkgs/servers/pingvin-share/frontend.nix
index 0a4c944a37b9..c19e26ceced7 100644
--- a/pkgs/servers/pingvin-share/frontend.nix
+++ b/pkgs/servers/pingvin-share/frontend.nix
@@ -8,9 +8,9 @@
 
 buildNpmPackage {
   pname = "pingvin-share-frontend";
-  inherit version;
+  inherit src version;
 
-  src = "${src}/frontend";
+  sourceRoot = "source/frontend";
 
   npmInstallFlags = [ "--build-from-source" ];
   installPhase = ''
```
