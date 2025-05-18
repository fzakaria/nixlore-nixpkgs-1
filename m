From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geteduroam: init at 0.10
Date: Sun, 18 May 2025 20:01:17 +0000
Message-ID: <408187.rc2094614008@nixpkgs.nixlore.dev>
In-Reply-To: <408187.rc2094350642@nixpkgs.nixlore.dev>
References: <408187@nixpkgs.nixlore.dev> <408187.rc2094350642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408187#discussion_r2094614008
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geteduroam/package.nix b/pkgs/by-name/ge/geteduroam/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "geteduroam";
> +    repo = "linux-app";
> +    tag = finalAttrs.version;
> +    hash = "sha256-Mtzt6i8vJ5M8T0vrAOxXhawlhCmCMEnDQz0Jo6uV88A=";
> +  };
> +
> +  vendorHash = "sha256-b06wnqT88J7etNTFJ6nE9Uo0gOQOGvvs0vPNnJr6r4Q=";

```patch
diff --git a/pkgs/by-name/ge/geteduroam-cli/package.nix b/pkgs/by-name/ge/geteduroam-cli/package.nix
index 082e254ce61a..c6e0ca6572cf 100644
--- a/pkgs/by-name/ge/geteduroam-cli/package.nix
+++ b/pkgs/by-name/ge/geteduroam-cli/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  geteduroam,
 }:
 buildGoModule (finalAttrs: {
   pname = "geteduroam-cli";
@@ -31,6 +32,9 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests = {
+      inherit geteduroam;
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/ge/geteduroam/package.nix b/pkgs/by-name/ge/geteduroam/package.nix
index 5430f2cfed87..08c271bf8607 100644
--- a/pkgs/by-name/ge/geteduroam/package.nix
+++ b/pkgs/by-name/ge/geteduroam/package.nix
@@ -4,8 +4,10 @@
   fetchFromGitHub,
   symlinkJoin,
   versionCheckHook,
+  nix-update-script,
   makeWrapper,
   wrapGAppsHook4,
+  geteduroam-cli,
   cairo,
   gdk-pixbuf,
   glib,
@@ -17,16 +19,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "geteduroam";
-  version = "0.10";
-
-  src = fetchFromGitHub {
-    owner = "geteduroam";
-    repo = "linux-app";
-    tag = finalAttrs.version;
-    hash = "sha256-Mtzt6i8vJ5M8T0vrAOxXhawlhCmCMEnDQz0Jo6uV88A=";
-  };
-
-  vendorHash = "sha256-b06wnqT88J7etNTFJ6nE9Uo0gOQOGvvs0vPNnJr6r4Q=";
+  inherit (geteduroam-cli) version src vendorHash;
 
   subPackages = [
     "cmd/geteduroam-gui"
@@ -75,6 +68,12 @@ buildGoModule (finalAttrs: {
         pango.out
       ];
     };
+    tests = {
+      inherit geteduroam-cli;
+    };
+    updateScript = nix-update-script {
+      attrPath = "geteduroam-cli";
+    };
   };
 
   meta = {
```

All the things have to both consider and to do to avoid the plethora of pitfalls there are in a bid to reuse the `src` IMO outweigh the gains in cleanliness. Repeating the `src` expressions will not put any extra data into the cache anyway. 

Any of our attempts at trying to reuse code by joining the packages into a single file with a bunch of if-else conditionals will only lessen future agility and be outdone by the tarball compression anyway.

I propose we don't merge or borrow between the packages.
