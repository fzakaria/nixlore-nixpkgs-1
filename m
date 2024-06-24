From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] klee: add mainProgram
Date: Mon, 24 Jun 2024 04:40:56 +0000
Message-ID: <322101.patch.04ffe0a10e4f@nixpkgs.nixlore.dev>
In-Reply-To: <322101@nixpkgs.nixlore.dev>
References: <322101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322101/commits/04ffe0a10e4fcc6f277a959b226e10f71479439e
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bc9fffbb3b62a9894c3bcd49356f09cb02adafd6)
---
 pkgs/applications/science/logic/klee/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
index 55feccf50e44..fb02c6d40b9d 100644
--- a/pkgs/applications/science/logic/klee/default.nix
+++ b/pkgs/applications/science/logic/klee/default.nix
@@ -129,7 +129,8 @@ llvmPackages.stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    description = "A symbolic virtual machine built on top of LLVM";
+    mainProgram = "klee";
+    description = "Symbolic virtual machine built on top of LLVM";
     longDescription = ''
       KLEE is a symbolic virtual machine built on top of the LLVM compiler
       infrastructure. Currently, there are two primary components:
