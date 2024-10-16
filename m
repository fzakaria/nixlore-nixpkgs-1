From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: optionally hide buy button
Date: Wed, 16 Oct 2024 21:51:45 +0000
Message-ID: <349147.patch.5a424fd5b8de@nixpkgs.nixlore.dev>
In-Reply-To: <349147@nixpkgs.nixlore.dev>
References: <349147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349147/commits/5a424fd5b8de96a47a9777709544da0b47f14f55
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index fcbfb2607f02..935f9e03805e 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -23,6 +23,8 @@
   libheif,
   vips,
   perl,
+  # overrides
+  hideBuyButton ? false,
 }:
 let
   buildNpmPackage' = buildNpmPackage.override { inherit nodejs; };
@@ -105,6 +107,11 @@ let
     src = "${src}/web";
     inherit (sources.components.web) npmDepsHash;
 
+    postPatch = lib.optionalString hideBuyButton ''
+      substituteInPlace src/lib/components/shared-components/side-bar/purchase-info.svelte \
+        --replace-fail "showBuyButton = getButtonVisibility()" "showBuyButton = false"
+    '';
+
     preBuild = ''
       rm node_modules/@immich/sdk
       ln -s ${openapi} node_modules/@immich/sdk
