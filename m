From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-chromecast: 0.3.1 -> 0.3.2
Date: Sun, 03 Nov 2024 11:11:34 +0000
Message-ID: <353343.patch.b6d2d45b027d@nixpkgs.nixlore.dev>
In-Reply-To: <353343@nixpkgs.nixlore.dev>
References: <353343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353343/commits/b6d2d45b027ddecd9a0c3016226c6f0245c3ccc3
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch `buildGo122Module` back to `buildGoModule`
as version 0.3.2 works with and requires go 1.23.
---
 pkgs/by-name/go/go-chromecast/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/go-chromecast/package.nix b/pkgs/by-name/go/go-chromecast/package.nix
index 52a8321c300e..8dda0c17d6bb 100644
--- a/pkgs/by-name/go/go-chromecast/package.nix
+++ b/pkgs/by-name/go/go-chromecast/package.nix
@@ -1,25 +1,24 @@
 {
   lib,
-  buildGo122Module,
+  buildGoModule,
   fetchFromGitHub,
   installShellFiles,
   stdenvNoCC,
   versionCheckHook,
 }:
 
-# "go test" fails with go 1.23
-buildGo122Module rec {
+buildGoModule rec {
   pname = "go-chromecast";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "vishen";
     repo = "go-chromecast";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Kzo8iWj4mtnX1Jxm2sLsnmEOmpzScxWHZ/sLYYm3vQI=";
+    hash = "sha256-R1VGgustsKRoVZFiH2wuYRRSOolWIYq33H0DyQXHDvg=";
   };
 
-  vendorHash = "sha256-cEUlCR/xtPJJSWplV1COwV6UfzSmVArF4V0pJRk+/Og=";
+  vendorHash = "sha256-EI37KPdNxPXdgmxvawTiRQ516dLxt5o0iYvGcAHXdUw=";
 
   CGO_ENABLED = 0;
 
