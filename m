From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] keyscope: remove with lib;
Date: Sun, 05 Jan 2025 21:24:42 +0000
Message-ID: <371261.patch.f9592494be12@nixpkgs.nixlore.dev>
In-Reply-To: <371261@nixpkgs.nixlore.dev>
References: <371261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371261/commits/f9592494be1221739c3f3fbc98f65d28a585b293
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keyscope/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/keyscope/default.nix b/pkgs/tools/security/keyscope/default.nix
index c1f037199e5b..182f41d0317f 100644
--- a/pkgs/tools/security/keyscope/default.nix
+++ b/pkgs/tools/security/keyscope/default.nix
@@ -45,12 +45,12 @@ rustPlatform.buildRustPackage rec {
   # Test require network access
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Key and secret workflow (validation, invalidation, etc.) tool";
     homepage = "https://github.com/spectralops/keyscope";
     changelog = "https://github.com/spectralops/keyscope/blob/v${version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ figsoda ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ figsoda ];
     mainProgram = "keyscope";
   };
 }
