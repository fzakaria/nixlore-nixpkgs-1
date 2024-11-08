From: "Peter Waller" <p@pwaller.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.*: Expose meta.version and meta.rev
Date: Fri, 08 Nov 2024 12:55:11 +0000
Message-ID: <354478.patch.36b7f424118c@nixpkgs.nixlore.dev>
In-Reply-To: <354478@nixpkgs.nixlore.dev>
References: <354478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354478/commits/36b7f424118c73cc2291a8353191b9e6bac9e442
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a way to determine the exact version of a package from the package itself.

```
nix eval --json .#llvmPackages_18.llvm.meta.version | jq .
"18.1.8"
nix eval --json .#llvmPackages_18.llvm.meta.rev | jq .
null

nix eval --json .#llvmPackages_git.llvm.meta.version | jq .
"20.0.0-unstable-2024-10-07"
nix eval --json .#llvmPackages_git.llvm.meta.rev | jq .
"0e8555d4dbfdfeddc01dc2ecf9a9b6e804f7b645"
```

Signed-off-by: Peter Waller <p@pwaller.net>
---
 pkgs/development/compilers/llvm/common/common-let.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/common-let.nix b/pkgs/development/compilers/llvm/common/common-let.nix
index f87af997361c..0d8b69bc2223 100644
--- a/pkgs/development/compilers/llvm/common/common-let.nix
+++ b/pkgs/development/compilers/llvm/common/common-let.nix
@@ -24,6 +24,9 @@ rec {
       lib.optionals (lib.versionAtLeast release_version "7") lib.platforms.riscv ++
       lib.optionals (lib.versionAtLeast release_version "14") lib.platforms.m68k ++
       lib.optionals (lib.versionAtLeast release_version "16") lib.platforms.loongarch64;
+
+    version = releaseInfo.version;
+    rev = releaseInfo.original.rev or null;
   };
 
   releaseInfo =
