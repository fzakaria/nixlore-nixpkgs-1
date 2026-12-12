From: "elopez" <elopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc: TH sometimes SIGILLs on aarch64-linux
Date: Sat, 12 Dec 2026 14:06:49 +0000
Message-ID: <601170.c7652967826@nixpkgs.nixlore.dev>
In-Reply-To: <601170@nixpkgs.nixlore.dev>
References: <601170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601170#issuecomment-7652967826
X-GitHub-Login: elopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the following change locally, and `nix-build --no-out-link th.nix --arg nixpkgs /path/patched-nixpkgs` succeeds now
```
stripping (with command /nix/store/vck289xg4nh3ar5x8y327z3nyss8k299-binutils-2.46/bin/strip and flags -S --keep-file-symbols) in /nix/store/5s14gq6c15c1zzz4xsds33n4ph25275v-ghc-9.12.4.20261118/lib /nix/store/5s14gq6c15c1zzz4xsds33n4ph25275v-ghc-9.12.4.20261118/bin
copying 2 paths...
copying path '/nix/store/zddcl089qm98yj7gqqnjarkf49bqb4px-ghc-9.12.4.20261118-doc' from 'ssh-ng://builder@linux-builder'...
copying path '/nix/store/5s14gq6c15c1zzz4xsds33n4ph25275v-ghc-9.12.4.20261118' from 'ssh-ng://builder@linux-builder'...
building '/nix/store/mvs60cm8m6aysi55k63vrkncv9x62w27-ghc-27807-th-repro.drv' on 'ssh-ng://builder@linux-builder'...
building '/nix/store/mvs60cm8m6aysi55k63vrkncv9x62w27-ghc-27807-th-repro.drv'...
Template Haskell splice returned 2
copying 1 paths...
copying path '/nix/store/0jj9ab22fqq23a3xxbm7z1aywyhmwfvb-ghc-27807-th-repro' from 'ssh-ng://builder@linux-builder'...
/nix/store/0jj9ab22fqq23a3xxbm7z1aywyhmwfvb-ghc-27807-th-repro
```
nixpkgs patch
```diff
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 4fcdf3f1e..93df4920b 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -299,6 +299,24 @@
           sha256 = "0w5fx413z924bi2irsy1l4xapxxhrq158b5gn6jzrbsmhvmpirs0";
         })
       ]
+      # A far branch with a nonzero addend can crash Template Haskell splices.
+      # https://gitlab.haskell.org/ghc/ghc/-/issues/27807
+      ++
+        lib.optionals
+          (
+            stdenv.targetPlatform.isAarch64
+            && stdenv.targetPlatform.isElf
+            && lib.versionAtLeast version "9.12"
+            && lib.versionOlder version "9.15"
+          )
+          [
+            (fetchpatch {
+              name = "ghc-rts-aarch64-veneer-addend.patch";
+              url = "https://gitlab.haskell.org/ghc/ghc/-/commit/c64fc3194b622d98d02052c2e1abb26b80ae0671.patch";
+              includes = [ "rts/linker/elf_reloc_aarch64.c" ];
+              hash = "sha256-2fswaStG3GkDyYBragaLPybcNRXUD34RwioX+zW39pM=";
+            })
+          ]

       # Unreleased or still in-progress upstream cross fixes
       ++ lib.optionals (lib.versionAtLeast version "9.10" && lib.versionOlder version "9.15") [
```
