From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] discrete-scroll: 0.1.1 -> 1.2.1
Date: Tue, 26 Nov 2024 23:43:43 +0000
Message-ID: <359465.patch.e58e1161de26@nixpkgs.nixlore.dev>
In-Reply-To: <359465@nixpkgs.nixlore.dev>
References: <359465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359465/commits/e58e1161de26151338265b3830f83c157a05b011
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discrete-scroll/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/discrete-scroll/package.nix b/pkgs/by-name/di/discrete-scroll/package.nix
index e6ceb4f72b8c..f3b0f1c98109 100644
--- a/pkgs/by-name/di/discrete-scroll/package.nix
+++ b/pkgs/by-name/di/discrete-scroll/package.nix
@@ -6,18 +6,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "discrete-scroll";
-  version = "0.1.1";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "emreyolcu";
     repo = "discrete-scroll";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-D+7HxNuNLwMamm3j1zT1iHOpFXIcrx4SpZNKPie5Eys=";
+    hash = "sha256-FYYtJUl1tvMu9yMK5VpHmMeM6otDIpoOvSGTjYNPBr0=";
   };
 
   buildPhase = ''
     runHook preBuild
-    $CC -O3 -framework Cocoa DiscreteScroll/main.m
+    $CC -O3 -framework ApplicationServices DiscreteScroll/main.c
     runHook postBuild
   '';
 
