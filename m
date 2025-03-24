From: "thiloho" <123883702+thiloho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] archtika: also pass web to passthru to update npmDepsHash
Date: Mon, 24 Mar 2025 10:52:55 +0000
Message-ID: <392678.patch.2c916c0352c3@nixpkgs.nixlore.dev>
In-Reply-To: <392678@nixpkgs.nixlore.dev>
References: <392678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392678/commits/2c916c0352c301253c75233232673290f5db76ce
X-GitHub-Login: thohlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archtika/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/archtika/package.nix b/pkgs/by-name/ar/archtika/package.nix
index 979126012985..51d948b6c7d3 100644
--- a/pkgs/by-name/ar/archtika/package.nix
+++ b/pkgs/by-name/ar/archtika/package.nix
@@ -21,7 +21,7 @@ let
   web = buildNpmPackage {
     name = "web-app";
     src = "${src}/web-app";
-    npmDepsHash = "sha256-RTyo7K/Hr1hBGtcBKynrziUInl91JqZl84NkJg16ufA=";
+    npmDepsHash = "sha256-2udi8vLLvdoZxIyRKLOCfEpEMsooxsIrM1wiua1QPAI=";
     npmFlags = [ "--legacy-peer-deps" ];
     installPhase = ''
       mkdir -p $out/web-app
@@ -51,7 +51,7 @@ symlinkJoin {
   ];
 
   passthru = {
-    inherit src;
+    inherit src web;
     updateScript = nix-update-script { };
   };
 
