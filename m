From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] oo7: re-add updateScript
Date: Thu, 27 Feb 2025 10:11:51 +0000
Message-ID: <385515.patch.3211543c16a6@nixpkgs.nixlore.dev>
In-Reply-To: <385515@nixpkgs.nixlore.dev>
References: <385515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385515/commits/3211543c16a65bc04878bac61d714666f72e1277
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/oo/oo7/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oo/oo7/package.nix b/pkgs/by-name/oo/oo7/package.nix
index 4fcd76aedd5f..9bf7fe199550 100644
--- a/pkgs/by-name/oo/oo7/package.nix
+++ b/pkgs/by-name/oo/oo7/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
   oo7,
   openssl,
   pkg-config,
@@ -41,8 +42,7 @@ rustPlatform.buildRustPackage rec {
   passthru = {
     tests.testVersion = testers.testVersion { package = oo7; };
 
-    # TODO: re-enable this when upstream adds a Cargo.lock
-    # updateScript = nix-update-script { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
