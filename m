From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/25] cloudflared: mark broken
Date: Fri, 28 Mar 2025 14:36:48 +0000
Message-ID: <394017.patch.418ac80e0424@nixpkgs.nixlore.dev>
In-Reply-To: <394017@nixpkgs.nixlore.dev>
References: <394017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394017/commits/418ac80e0424a758a0da64f9c9a1792664344a5f
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../networking/cloudflared/default.nix        | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 16 +---------------
 2 files changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
index d052224d43f3..1449e5040fd4 100644
--- a/pkgs/applications/networking/cloudflared/default.nix
+++ b/pkgs/applications/networking/cloudflared/default.nix
@@ -7,6 +7,22 @@
   gitUpdater,
 }:
 
+let
+  # https://github.com/cloudflare/cloudflared/issues/1151#issuecomment-1888819250
+  # buildGoModule = buildGoModule.override {
+  #   go = buildPackages.go_1_22.overrideAttrs {
+  #     pname = "cloudflare-go";
+  #     version = "1.22.2-devel-cf";
+  #     src = fetchFromGitHub {
+  #       owner = "cloudflare";
+  #       repo = "go";
+  #       rev = "ec0a014545f180b0c74dfd687698657a9e86e310";
+  #       sha256 = "sha256-oQQ9Jyh8TphZSCaHqaugTL7v0aeZjyOdVACz86I2KvU=";
+  #     };
+  #   };
+  # };
+in
+
 buildGoModule rec {
   pname = "cloudflared";
   version = "2025.2.1";
@@ -91,5 +107,8 @@ buildGoModule rec {
       qjoly
     ];
     mainProgram = "cloudflared";
+    # cloudflared requires a fork of go 1.22 to build (see override above),
+    # but go 1.22 is EOL and the toolchain has been removed from nixpkgs.
+    broken = true;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc12d92bae17..00c034246714 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2233,21 +2233,7 @@ with pkgs;
 
   cloud-init = python3.pkgs.callPackage ../tools/virtualization/cloud-init { inherit systemd; };
 
-  cloudflared = callPackage ../applications/networking/cloudflared {
-    # https://github.com/cloudflare/cloudflared/issues/1151#issuecomment-1888819250
-    buildGoModule = buildGoModule.override {
-      go = buildPackages.go_1_22.overrideAttrs {
-        pname = "cloudflare-go";
-        version = "1.22.2-devel-cf";
-        src = fetchFromGitHub {
-          owner = "cloudflare";
-          repo = "go";
-          rev = "ec0a014545f180b0c74dfd687698657a9e86e310";
-          sha256 = "sha256-oQQ9Jyh8TphZSCaHqaugTL7v0aeZjyOdVACz86I2KvU=";
-        };
-      };
-    };
-  };
+  cloudflared = callPackage ../applications/networking/cloudflared { };
 
   clingo = callPackage ../applications/science/logic/potassco/clingo.nix { };
 
