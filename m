From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgbm: 24.3.3 -> 24.3.4
Date: Thu, 23 Jan 2025 08:59:08 +0000
Message-ID: <376049.patch.3e3c1f8f3970@nixpkgs.nixlore.dev>
In-Reply-To: <376049@nixpkgs.nixlore.dev>
References: <376049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376049/commits/3e3c1f8f39708ef71fed25bcf96a7a68e6884e3c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't revert to common src, because this makes tracking future updates easier.
---
 pkgs/development/libraries/mesa/gbm.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/gbm.nix b/pkgs/development/libraries/mesa/gbm.nix
index 412f30fa150e..42d8f1b48b64 100644
--- a/pkgs/development/libraries/mesa/gbm.nix
+++ b/pkgs/development/libraries/mesa/gbm.nix
@@ -17,14 +17,17 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "mesa-libgbm";
-  version = "24.3.3";
+
+  # We don't use the versions from common.nix, because libgbm is a world rebuild,
+  # so the updates need to happen separately on staging.
+  version = "24.3.4";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
     rev = "mesa-${version}";
-    hash = "sha256-OThJ/txyJ6p879jG5qOXX6mL27t7Uz/tbr620iRMeIc=";
+    hash = "sha256-1RUHbTgcCxdDrWjqB0EG4Ny/nwdjQHHpyPauiW/yogU=";
   };
 
   mesonAutoFeatures = "disabled";
