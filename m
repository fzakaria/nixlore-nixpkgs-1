From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] xtl: remove with lib
Date: Thu, 05 Jun 2025 18:53:16 +0000
Message-ID: <414307.patch.4ce296802e0b@nixpkgs.nixlore.dev>
In-Reply-To: <414307@nixpkgs.nixlore.dev>
References: <414307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414307/commits/4ce296802e0be67730f3b03ad436844ea4a04c4b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xt/xtl/package.nix b/pkgs/by-name/xt/xtl/package.nix
index 2ca5932ac793..488dc13d6547 100644
--- a/pkgs/by-name/xt/xtl/package.nix
+++ b/pkgs/by-name/xt/xtl/package.nix
@@ -24,11 +24,11 @@ stdenv.mkDerivation rec {
   nativeCheckInputs = [ doctest ];
   checkTarget = "xtest";
 
-  meta = with lib; {
+  meta = {
     description = "Basic tools (containers, algorithms) used by other quantstack packages";
     homepage = "https://github.com/xtensor-stack/xtl";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ cpcloud ];
-    platforms = platforms.all;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ cpcloud ];
+    platforms = lib.platforms.all;
   };
 }
