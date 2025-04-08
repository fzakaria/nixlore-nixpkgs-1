From: "Joe Neeman" <joeneeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix nickel on aarch64-linux
Date: Tue, 08 Apr 2025 14:29:43 +0000
Message-ID: <397113.patch.7a4655c38a35@nixpkgs.nixlore.dev>
In-Reply-To: <397113@nixpkgs.nixlore.dev>
References: <397113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397113/commits/7a4655c38a35aa68a7773edc17e2c73233856b98
X-GitHub-Login: jneem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nickel/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
index 6be15bb7d196..71603f47ae29 100644
--- a/pkgs/by-name/ni/nickel/package.nix
+++ b/pkgs/by-name/ni/nickel/package.nix
@@ -61,6 +61,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "dep:comrak" "comrak"
   '';
 
+  cargoTestFlags = [
+    # Skip the py-nickel tests because linking them fails on aarch64, and we
+    # aren't packaging py-nickel anyway
+    "--workspace"
+    "--exclude=py-nickel"
+  ];
+
   checkFlags = [
     # https://github.com/tweag/nickel/blob/1.10.0/git/tests/main.rs#L60
     # fails because src is not a git repo
@@ -99,10 +106,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
       matthiasbeyer
     ];
     mainProgram = "nickel";
-    badPlatforms = [
-      # collect2: error: ld returned 1 exit status
-      # undefined reference to `PyExc_TypeError'
-      "aarch64-linux"
-    ];
   };
 })
