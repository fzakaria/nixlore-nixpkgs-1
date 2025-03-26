From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.testEqualContents: Fix diffoscope false positive
Date: Wed, 26 Mar 2025 12:47:07 +0000
Message-ID: <393381.rc2014070688@nixpkgs.nixlore.dev>
In-Reply-To: <393381.patch.36eba9ca9e1d@nixpkgs.nixlore.dev>
References: <393381@nixpkgs.nixlore.dev> <393381.patch.36eba9ca9e1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393381#discussion_r2014070688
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

Do we need to check executable bit for directories? I assume directories should always have executable bit set in Nix store since it cannot be represented in [NAR](https://nix.dev/manual/nix/2.22/protocols/nix-archive).

Hm, though this doesn’t seem to be the case now…

```
nix-repl> :b pkgs.runCommand "foo" { } "mkdir -p $out/foo && chmod -x $out/foo"

This derivation produced the following outputs:
  out -> /nix/store/1xnsf9n8ar37vhbb0w6fjciaf8bkz7w1-foo

$ ls -al /nix/store/1xnsf9n8ar37vhbb0w6fjciaf8bkz7w1-foo
total 0
dr-xr-xr-x 1 root root     6 Jan  1  1970 ./
drwxrwxr-t 1 root nixbld 11M Mar 26 15:41 ../
dr--r--r-- 1 root root     0 Jan  1  1970 foo/

$ ls -al /nix/store/1xnsf9n8ar37vhbb0w6fjciaf8bkz7w1-foo/foo
ls: cannot access '/nix/store/1xnsf9n8ar37vhbb0w6fjciaf8bkz7w1-foo/foo/.': Permission denied
ls: cannot access '/nix/store/1xnsf9n8ar37vhbb0w6fjciaf8bkz7w1-foo/foo/..': Permission denied
total 0
d????????? ? ? ? ?            ? ./
d????????? ? ? ? ?            ? ../

$ nix nar pack /nix/store/1xnsf9n8ar37vhbb0w6fjciaf8bkz7w1-foo >foo.nar
$ nix nar ls --json --recursive foo.nar /
{"entries":{"foo":{"entries":{},"type":"directory"}},"type":"directory"}
```

```
nix-repl> :b pkgs.runCommand "foo" { } "mkdir -p $out/foo && touch $out/foo/bar && chmod -x $out/foo"

This derivation produced the following outputs:
  out -> /nix/store/6nbxwp349lfbk3yrd2mgv3nya78s7bp8-foo

$ ls -al  /nix/store/6nbxwp349lfbk3yrd2mgv3nya78s7bp8-foo
total 0
dr-xr-xr-x 1 root root     6 Jan  1  1970 ./
drwxrwxr-t 1 root nixbld 11M Mar 26 15:49 ../
dr--r--r-- 1 root root     6 Jan  1  1970 foo/

$ ls -al  /nix/store/6nbxwp349lfbk3yrd2mgv3nya78s7bp8-foo/foo
ls: cannot access '/nix/store/6nbxwp349lfbk3yrd2mgv3nya78s7bp8-foo/foo/.': Permission denied
ls: cannot access '/nix/store/6nbxwp349lfbk3yrd2mgv3nya78s7bp8-foo/foo/..': Permission denied
ls: cannot access '/nix/store/6nbxwp349lfbk3yrd2mgv3nya78s7bp8-foo/foo/bar': Permission denied
total 0
d????????? ? ? ? ?            ? ./
d????????? ? ? ? ?            ? ../
-????????? ? ? ? ?            ? bar

$ nix nar pack /nix/store/6nbxwp349lfbk3yrd2mgv3nya78s7bp8-foo >foo.nar
error: getting status of '/nix/store/6nbxwp349lfbk3yrd2mgv3nya78s7bp8-foo/foo/bar': Permission denied
```
