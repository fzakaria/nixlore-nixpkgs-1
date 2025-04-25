From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.fileset.toSource complains about symlinks outside its root
Date: Fri, 25 Apr 2025 23:16:09 +0000
Message-ID: <393845.c2831589121@nixpkgs.nixlore.dev>
In-Reply-To: <393845@nixpkgs.nixlore.dev>
References: <393845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393845#issuecomment-2831589121
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah I got the ping originally but didn't have time then :)

Thanks for the reproducer! I boiled it down to just `builtins.readFileType`, which `lib.fileset` heavily depends upon underneath:

```
$ nix-instantiate --eval -E 'builtins.readFileType ./link/pyproject.toml'
error: path '/home/infinisil/src/broken-fileset/link' is a symlink
```

Turns out that builtin doesn't support any paths with any symlinks. And while we could _detect_ symlinks (by sequentially checking if any of `/`, `/home`, `/home/infinisil`, ... are one), there's no builtin that would allow _resolving_ symlinks.

While it might be possible with a lot of effort to have _a_ version of `lib.fileset` that doesn't rely on that builtin, it would probably not be able to support all the current features. So I believe this is out of the hands of `lib.fileset` and depends on Nix having extended builtins.

In particular, a `builtins.canonicalPath` with the same behavior as the `realpath` command would be best. I recommend opening an issue in the Nix repo for this. cc @roberth
