From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libsnark: remove nested `with lib;` in meta
Date: Sat, 02 Nov 2024 17:26:53 +0000
Message-ID: <353177.patch.a8873dec444c@nixpkgs.nixlore.dev>
In-Reply-To: <353177@nixpkgs.nixlore.dev>
References: <353177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353177/commits/a8873dec444ccfcf47caf0afc5e65031bb737101
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/li/libsnark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsnark/package.nix b/pkgs/by-name/li/libsnark/package.nix
index 2c070639b055..9fe0ae7e5e5f 100644
--- a/pkgs/by-name/li/libsnark/package.nix
+++ b/pkgs/by-name/li/libsnark/package.nix
@@ -39,10 +39,10 @@ stdenv.mkDerivation {
     fetchSubmodules = true;
   };
 
-  meta = with lib; {
+  meta = {
     description = "C++ library for zkSNARKs";
     homepage = "https://github.com/scipr-lab/libsnark";
-    license = licenses.mit;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
   };
 }
