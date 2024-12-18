From: "Peter Waller" <p@pwaller.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.llvm: Relax replace-fail in tests
Date: Wed, 18 Dec 2024 22:33:37 +0000
Message-ID: <366358.patch.002b5ce885c6@nixpkgs.nixlore.dev>
In-Reply-To: <366358@nixpkgs.nixlore.dev>
References: <366358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366358/commits/002b5ce885c6a382023af63d750a1156e236c2af
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is at least one of these which isn't always present across all
LLVM version, so relax it to --replace-quiet.

Signed-off-by: Peter Waller <p@pwaller.net>
---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index b17844869086..2e248209819a 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -307,8 +307,8 @@ stdenv.mkDerivation (finalAttrs: {
       ; do
       echo "PATCH: $f"
       substituteInPlace $f \
-        --replace-fail 'Starting llvm::' 'Starting {{.*}}' \
-        --replace-fail 'Finished llvm::' 'Finished {{.*}}'
+        --replace-quiet 'Starting llvm::' 'Starting {{.*}}' \
+        --replace-quiet 'Finished llvm::' 'Finished {{.*}}'
     done
   '' +
     # gcc-13 fix
