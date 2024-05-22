From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fider-frontend: fix playwright and esbuild
Date: Wed, 22 May 2024 15:51:59 +0000
Message-ID: <313713.patch.5c60e1fe207a@nixpkgs.nixlore.dev>
In-Reply-To: <313713@nixpkgs.nixlore.dev>
References: <313713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313713/commits/5c60e1fe207ae95620154ddcd28d054757cf485c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fider/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/by-name/fi/fider/package.nix b/pkgs/by-name/fi/fider/package.nix
index 6e357272792b..38cf86259d7d 100644
--- a/pkgs/by-name/fi/fider/package.nix
+++ b/pkgs/by-name/fi/fider/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   fetchFromGitHub,
   buildNpmPackage,
+  esbuild,
 }:
 
 let
@@ -28,11 +29,35 @@ let
     ];
   };
 
+  esbuild' = esbuild.override {
+    buildGoModule = args: buildGoModule (args // rec {
+      version = "0.14.38";
+      src = fetchFromGitHub {
+        owner = "evanw";
+        repo = "esbuild";
+        rev = "v${version}";
+        hash = "sha256-rvMi1oC7qGidvi4zrm9KCMMntu6LJGVOGN6VmU2ivQE=";
+      };
+      vendorHash = "sha256-QPkBR+FscUc3jOvH7olcGUhM6OW4vxawmNJuRQxPuGs=";
+    });
+  };
+
   frontend = buildNpmPackage {
     inherit src version;
     pname = "fider-frontend";
 
+    dontNpmBuild = true;
+
+    nativeBuildInputs = [
+      esbuild'
+    ];
+
     npmDepsHash = "sha256-YsWRJab/dPiZxBwvE0B3cf/L8CJpdTrOD+bWU4OSX+o=";
+
+    env = {
+      PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = 1;
+      ESBUILD_BINARY_PATH = lib.getExe esbuild';
+    };
   };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
