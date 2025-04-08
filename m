From: "Joe Neeman" <joeneeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix nickel on aarch64-linux
Date: Tue, 08 Apr 2025 06:38:04 +0000
Message-ID: <397009.patch.ea91d6db642c@nixpkgs.nixlore.dev>
In-Reply-To: <397009@nixpkgs.nixlore.dev>
References: <397009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397009/commits/ea91d6db642c13faf4754ef86f0175aa58696b88
X-GitHub-Login: jneem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nickel/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
index 6be15bb7d196..54382d12c1e3 100644
--- a/pkgs/by-name/ni/nickel/package.nix
+++ b/pkgs/by-name/ni/nickel/package.nix
@@ -62,6 +62,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   checkFlags = [
+    # Skip the py-nickel tests because linking them fails on aarch64, and we
+    # aren't packaging py-nickel anyway
+    "--workspace"
+    "--exclude=py-nickel"
     # https://github.com/tweag/nickel/blob/1.10.0/git/tests/main.rs#L60
     # fails because src is not a git repo
     # `cmd.current_dir(repo.path()).output()` errors with `NotFound`
@@ -99,10 +103,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
