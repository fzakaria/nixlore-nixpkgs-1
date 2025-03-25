From: "r14c" <hello@r14c.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] cleanup
Date: Tue, 25 Mar 2025 19:09:03 +0000
Message-ID: <393168.patch.67b8ff1ecf4f@nixpkgs.nixlore.dev>
In-Reply-To: <393168@nixpkgs.nixlore.dev>
References: <393168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393168/commits/67b8ff1ecf4f2e3c68c01f87207d9d3a846874e5
X-GitHub-Login: r14c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/overrides.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index e07d9299dc28..708a29471ebe 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -327,12 +327,9 @@ in
   crypt = broken;
   hypergiant =
     old:
-    (
-      (addToBuildInputsWithPkgConfig ([
-        pkgs.libepoxy
-      ]))
-      old
-    )
+    (addToBuildInputsWithPkgConfig [
+      pkgs.libepoxy
+    ] old)
     // (addToPropagatedBuildInputs (with chickenEggs; [
       bitstring
       gl-type
