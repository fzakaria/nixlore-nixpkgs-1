From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.testEqualContents: Fix diffoscope false positive
Date: Thu, 27 Mar 2025 17:01:38 +0000
Message-ID: <393381.rc2017166598@nixpkgs.nixlore.dev>
In-Reply-To: <393381.rc2014070688@nixpkgs.nixlore.dev>
References: <393381@nixpkgs.nixlore.dev> <393381.rc2014070688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393381#discussion_r2017166598
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -54,19 +54,46 @@
>    } ''
>      echo "Checking:"
>      printf '%s\n' "$assertion"
> -    if ! diffoscope --no-progress --text-color=always --exclude-directory-metadata=no -- "$actual" "$expected"
> +    # --exclude-directory-metadata=yes: This reports false positives such as the internal directory sizes,
> +    # so we work around this by excluding the directory metadata, and then checking the executable bits later.

> What kind of store did you use to achieve this - what does nix store ping say?

This is a default NixOS installation, user is trusted.
```
$ nix store ping
warning: 'nix store ping' is a deprecated alias for 'nix store info'
Store URL: daemon
Version: 2.25.5
Trusted: 1
```
cat /etc/nix/nix.conf
```
# WARNING: this file is generated from the nix.* options in
# your NixOS configuration, typically
# /etc/nixos/configuration.nix.  Do not edit it!
allowed-users = *
auto-optimise-store = false
builders = 
cores = 0
experimental-features = nix-command flakes
max-jobs = auto
require-sigs = true
sandbox = true
sandbox-fallback = false
substituters = https://cache.nixos.org/
system-features = nixos-test benchmark big-parallel kvm
trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
trusted-substituters = 
trusted-users = root @wheel
use-xdg-base-directories = true
warn-dirty = false
extra-sandbox-paths =
```
I can also reproduce this on stable Nix version from nixos-24.11:
```
$ nix store info
Store URL: daemon
Version: 2.24.12
Trusted: 1
```
```
$ nix repl
Nix 2.24.12
Type :? for help.
nix-repl> :lf nixpkgs
Added 16 variables.

nix-repl> lib.version
"24.11.20250327.b9c013a"

nix-repl> pkgs = legacyPackages.x86_64-linux

nix-repl> :b pkgs.runCommand "foo" { } "mkdir -p $out/foo && touch $out/foo/bar && chmod -x $out/foo"

This derivation produced the following outputs:
  out -> /nix/store/q4xw50il9f6fi6xs644wisqdx0vr6x1f-foo
[1 built, 0.0 MiB DL]
```
```
$ nix nar pack /nix/store/q4xw50il9f6fi6xs644wisqdx0vr6x1f-foo >/dev/null
error: getting status of '/nix/store/q4xw50il9f6fi6xs644wisqdx0vr6x1f-foo/foo/bar': Permission denied
```
```
$ stat /nix/store/q4xw50il9f6fi6xs644wisqdx0vr6x1f-foo/foo
  File: /nix/store/q4xw50il9f6fi6xs644wisqdx0vr6x1f-foo/foo
  Size: 6               Blocks: 0          IO Block: 4096   directory
Device: 0,43    Inode: 161713277   Links: 1
Access: (0444/dr--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2025-03-27 19:51:13.000000000 +0300
Modify: 1970-01-01 03:00:01.000000000 +0300
Change: 2025-03-27 19:51:13.297001247 +0300
 Birth: 2025-03-27 19:51:13.292001218 +0300
```
Alternatively,
```
nix build --impure --expr 'with import ./. { };
let
  script = "mkdir -p $out/foo && touch $out/foo/bar && chmod -x $out/foo";
  badDir = runCommand "bad-directory-permissions" { } script;
in runCommand "cat-file" { inherit badDir; } "stat $badDir/foo && cat $badDir/foo/bar"'
```
```
cat-file>   File: /nix/store/99swczlgqpmkqvsd8vzzlqygxw56giqz-bad-directory-permissions/foo
cat-file>   Size: 6             Blocks: 0          IO Block: 4096   directory
cat-file> Device: 0,33  Inode: 242781643   Links: 1
cat-file> Access: (0444/dr--r--r--)  Uid: (65534/  nobody)   Gid: (65534/ nogroup)
cat-file> Access: 2025-03-27 16:59:12.000000000 +0000
cat-file> Modify: 1970-01-01 00:00:01.000000000 +0000
cat-file> Change: 2025-03-27 16:59:12.461890171 +0000
cat-file>  Birth: 2025-03-27 16:59:12.461890171 +0000
cat-file> cat: /nix/store/99swczlgqpmkqvsd8vzzlqygxw56giqz-bad-directory-permissions/foo/bar: Permission denied
```
