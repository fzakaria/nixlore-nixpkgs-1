From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utpm: init at 0-unstable-2024-12-17
Date: Mon, 23 Dec 2024 09:15:56 +0000
Message-ID: <353341.c2559271155@nixpkgs.nixlore.dev>
In-Reply-To: <353341@nixpkgs.nixlore.dev>
References: <353341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353341#issuecomment-2559271155
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix the source 404 and more. You can remove the Cargo.lock.
```diff
diff --git a/pkgs/by-name/ut/utpm/package.nix b/pkgs/by-name/ut/utpm/package.nix
index 57f430da43bc..b474203e5435 100644
--- a/pkgs/by-name/ut/utpm/package.nix
+++ b/pkgs/by-name/ut/utpm/package.nix
@@ -7,20 +7,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "utpm";
-  version = "dev-0363e5";
+  version = "0-unstable-2024-12-17";
 
-  cargoLock = {
-    lockFile = ./Cargo.lock;
-    outputHashes = {
-      "typst-project-0.1.0" = "sha256-Qys3F6Maq0HpC/50yyAZRpsOQ+ePzaz/TuHdfjtQRwY";
-    };
-  };
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-fqGxor2PgsQemnPNoZkgNUNc7yRg2eqHTLzJAVpt6+8=";
 
   src = fetchFromGitHub {
     owner = "Thumuss";
     repo = pname;
-    rev = version;
-    hash = "sha256-fvdMhSbsknKHQ9GTlzB2keHYkBFV/FULcHAQnhTRoFo=";
+    rev = "6c2cabc8e7e696ea129f55aa7732a6be63bc2319";
+    hash = "sha256-uuET0BG2kBFEEWSSZ35h6+tnqTTjEHOP50GR3IkL+CE=";
   };
 
   env.OPENSSL_NO_VENDOR = 1;
@@ -32,8 +28,10 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
+  doCheck = false; # no tests
+
   meta = {
-    description = "A package manager for typst";
+    description = "Package manager for typst";
     longDescription = ''
       UTPM is a package manager for local and remote packages. Create quickly
       new projects and templates from a singular tool, and then publish it directly
```
