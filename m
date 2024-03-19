From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/67] Avoid top-level `with ...;` in pkgs/development/skaware-packages/s6-dns/default.nix
Date: Tue, 19 Mar 2024 23:07:46 +0000
Message-ID: <297289.patch.9840277fbe10@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/9840277fbe1003081fc4d45cfff2e695575fb532
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/skaware-packages/s6-dns/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/skaware-packages/s6-dns/default.nix b/pkgs/development/skaware-packages/s6-dns/default.nix
index b4229d2c216f..3adb037dfcd5 100644
--- a/pkgs/development/skaware-packages/s6-dns/default.nix
+++ b/pkgs/development/skaware-packages/s6-dns/default.nix
@@ -1,6 +1,8 @@
 { skawarePackages }:
 
-with skawarePackages;
+let
+  inherit (skawarePackages) buildPackage s6-dns skalibs;
+in
 
 buildPackage {
   pname = "s6-dns";
