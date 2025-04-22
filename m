From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/compilers/llvm/README.md
Date: Tue, 22 Apr 2025 13:57:52 +0000
Message-ID: <400854.patch.cd0972d3eee4@nixpkgs.nixlore.dev>
In-Reply-To: <400854@nixpkgs.nixlore.dev>
References: <400854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400854/commits/cd0972d3eee4fb2c429de46d4a88b1e7e2800002
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alyssa Ross <hi@alyssa.is>
---
 pkgs/development/compilers/llvm/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/README.md b/pkgs/development/compilers/llvm/README.md
index 2b1c2534b534..ca4e096eb002 100644
--- a/pkgs/development/compilers/llvm/README.md
+++ b/pkgs/development/compilers/llvm/README.md
@@ -85,7 +85,7 @@ To add an LLVM patch in the Nixpkgs tree,
 1. Put the patch in the corresponding directory (`<VERSION>/<PACKAGE>`).
 
    _Example_: If you want your patch to apply to clang version 12 (and, optionally, later versions), put it in `./12/clang`.
-2. Add the patch to the `patches` argument of the corresponding package in `./common`, guarded by a `lib.optional` or `lib.optionals` with the desired version constraints, passed through the `getVersionFile` function.
+2. Add the patch to the `patches` argument of the corresponding package in `./common`, guarded by a `lib.optionals` with the desired version constraints, passed through the `getVersionFile` function.
 
    _Example_: If you want the patch `./12/llvm/fix-llvm-issue-49955.patch` to apply to LLVM 12, add `lib.optional (lib.versions.major release_version == "12") (getVersionFile "llvm/fix-llvm-issue-49955.patch")` to `./common/llvm/default.nix`.
 3. If you wish for this single patch to apply to multiple versions of the package, extend the conditions in the `lib.optional` guard and add the corresponding constraints to `./common/patches.nix`; note that `after` is inclusive and `before` is exclusive.
