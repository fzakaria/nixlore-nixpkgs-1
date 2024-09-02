From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: 8.2-unstable-2024-07-01 -> 8.2-unstable-2024-08-30
Date: Mon, 02 Sep 2024 10:22:26 +0000
Message-ID: <338912.c2324372076@nixpkgs.nixlore.dev>
In-Reply-To: <338912@nixpkgs.nixlore.dev>
References: <338912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338912#issuecomment-2324372076
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
[nix-shell:~/nixpkgs]$ nixpkgs-review pr 338912
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/338912/head:refs/nixpkgs-review/1
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (7/7), done.
remote: Total 7 (delta 5), reused 7 (delta 5), pack-reused 0 (from 0)
Unpacking objects: 100% (7/7), 756 bytes | 756.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   2ade30b7af0e..8899e78e6c2e  master                -> refs/nixpkgs-review/0
 + d74c8541033b...ca37cc729326 refs/pull/338912/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/user/.cache/nixpkgs-review/pr-338912-1/nixpkgs 8899e78e6c2e0a40877525c88389b7f3abf5d408
Preparing worktree (detached HEAD 8899e78e6c2e)
Updating files: 100% (43011/43011), done.
HEAD is now at 8899e78e6c2e cairo-lang: 2.5.4 -> 2.8.0 (#338878)
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/user/.cache/nixpkgs-review/pr-338912-1/nixpkgs nixpkgs-overlays=/tmp/tmpea890ffp -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
error:
       … while querying the derivation named 'sbcl-cl-fam-20121125-git'

       … while calling the 'getAttr' builtin

         at /builtin/derivation.nix:19:19: (source not available)

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'sbcl-cl-fam-20121125-git'
         whose name attribute is located at /home/user/.cache/nixpkgs-review/pr-338912-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'nativeLibs' of derivation 'sbcl-cl-fam-20121125-git'

         at /home/user/.cache/nixpkgs-review/pr-338912-1/nixpkgs/pkgs/development/lisp-modules/ql.nix:254:7:

          253|     cl-fam = super.cl-fam.overrideLispAttrs (o: {
          254|       nativeLibs = [ pkgs.fam ];
             |       ^
          255|     });

       error: attribute 'fam' missing

       at /home/user/.cache/nixpkgs-review/pr-338912-1/nixpkgs/pkgs/development/lisp-modules/ql.nix:254:22:

          253|     cl-fam = super.cl-fam.overrideLispAttrs (o: {
          254|       nativeLibs = [ pkgs.fam ];
             |                      ^
          255|     });
       Did you mean one of bam, fac, faq, fasm or fdm?
https://github.com/NixOS/nixpkgs/pull/338912 failed to build: Failed to list packages: nix-env failed with exit code 1
```
