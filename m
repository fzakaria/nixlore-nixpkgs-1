From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] oo7: temporarily remove updateScript
Date: Wed, 19 Jun 2024 21:52:16 +0000
Message-ID: <321123.patch.9111403d164d@nixpkgs.nixlore.dev>
In-Reply-To: <321123@nixpkgs.nixlore.dev>
References: <321123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321123/commits/9111403d164db9db1f6e30cea033d0bc12066c87
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oo/oo7/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oo/oo7/package.nix b/pkgs/by-name/oo/oo7/package.nix
index eb929e0d31fa..a47b2c9f2f17 100644
--- a/pkgs/by-name/oo/oo7/package.nix
+++ b/pkgs/by-name/oo/oo7/package.nix
@@ -41,7 +41,9 @@ rustPlatform.buildRustPackage rec {
 
   passthru = {
     tests.testVersion = testers.testVersion { package = oo7; };
-    updateScript = nix-update-script { };
+
+    # TODO: re-enable this when upstream adds a Cargo.lock
+    # updateScript = nix-update-script { };
   };
 
   meta = with lib; {
