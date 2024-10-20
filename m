From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] crabfit-frontend: change tests to attrset
Date: Sun, 20 Oct 2024 11:13:25 +0000
Message-ID: <350000.patch.ef17bb6c8869@nixpkgs.nixlore.dev>
In-Reply-To: <350000@nixpkgs.nixlore.dev>
References: <350000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350000/commits/ef17bb6c886987383a0a238152d13e8e0b6671ea
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crabfit-frontend/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crabfit-frontend/package.nix b/pkgs/by-name/cr/crabfit-frontend/package.nix
index f6f3bc8a8c40..ff97835abcee 100644
--- a/pkgs/by-name/cr/crabfit-frontend/package.nix
+++ b/pkgs/by-name/cr/crabfit-frontend/package.nix
@@ -107,7 +107,9 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s /var/cache/crabfit $out/standalone/.next/cache
   '';
 
-  passthru.tests = [ nixosTests.crabfit ];
+  passthru.tests = {
+    inherit (nixosTests) crabfit;
+  };
 
   meta = {
     description = "Enter your availability to find a time that works for everyone";
