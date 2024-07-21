From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Sun, 21 Jul 2024 04:16:05 +0000
Message-ID: <264126.c2241456481@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2241456481
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, hopefully this is the last of it... just in time for Sage 10.4. Only 26 doctest failures.
## Linker warnings
Basically, the Python derivation litters a bunch of dead links in its `sysconfig` because it uses `nukeRefs`:
```
nix-shell -p python3 --command "python3 -m sysconfig"
```
Now, this isn't an issue when using GNU binutils because the `directory not found` warnings aren't emitted (by default, at least), but that's not the case on Darwin:
```
# cat $(nix-store --realize $(nix-instantiate -E --argstr system aarch64-darwin "{system ? builtins.defaultSystem }: with import <nixpkgs> {inherit system;}; runCommandCC ''test'' {} ''mkdir -p \$out; echo \"int main(){}\" | cc -x c - -Lnil &> \$out/ld_test''"))/ld_test
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
ld: warning: directory not found for option '-Lnil'

# cat $(nix-store --realize $(nix-instantiate -E --argstr system aarch64-linux "{system ? builtins.defaultSystem }: with import <nixpkgs> {inherit system;}; runCommandCC ''test'' {} ''mkdir -p \$out; echo \"int main(){}\" | cc -x c - -Lnil &> \$out/ld_test''"))/ld_test
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
```
So, how do we fix this? Monkeying around with the `ld-wrapper` is probably a bad idea; trying to properly cleanup python's sysconfig might be good for nixpkgs as a whole, but that's far beyond the scope of this PR. Although I wasn't able to apply a filter to on the specifically problematic compiler output, I _was_ able to pass `-w` to the linker to get it to shut up. Now, this is obviously not ideal as it might make it harder to spot a linker problem, but given that this is constrained just to Sage's Cython, it might be good enough for now.

## Packages
**Sage** Backported a few patches from 10.4, which I guess aren't going to stay backported for long. Fixed the linker warning problem; only doctests currently failing are Singular.

**Giac** Updated to 1.9.0-993; made it compile with `-std=c++17` and fixed a bug affecting all platforms when building without FLTK (I emailed both patches upstream to Parisse, in case he's interested). The tests requiring the GUI still fail and there are two other failures on `aarch64-darwin`, likely due to the jank way multiple Giac instances share the same PARI instance (in `pari.cc.old`; other platforms use `pari.cc` which doesn't have this issue). This is a big improvement from 1.9.0-43, although I did hit this minor bug that causes a doctest failure:
```
1>> sum(1/(1+k^2), k, -infinity, +infinity)
Warning, infinity is unsigned, perhaps you meant +infinity
Warning, infinity is unsigned, perhaps you meant +infinity
Warning, infinity is unsigned, perhaps you meant +infinity
0

File "/nix/store/0vwkw5ks7lzdi2rqvf2zfc6pzgqg4a61-sage-src-10.3/src/sage/symbolic/expression.pyx", line 13094, in sage.symbolic.expression.Expression.sum
Failed example:
    (sum(1/(1+k^2), k, -oo, oo, algorithm = 'giac')).factor()
Expected:
    pi*(e^(2*pi) + 1)/((e^pi + 1)*(e^pi - 1))
Got:
    0
```
**Linbox** There's the aforementioned "heisenbug" of a failing doctest, but I can't reproduce it. I turned on core dumping recently so maybe I'll get lucky and be able to get a stack trace ;)

**GAP** Dropped the upgrade to 13, but good news is I already reported the only error preventing that from building upstream and its been fixed. Less work for the future.

**Singular** So the docbuilding is failing because of these pesky `system` calls invoking a LaTeX compiler and invoking `xdg-open` on the result. I actually don't  know why this works on any platform, given `texdraw.sty` isn't even in `texliveSmall`. I tried adding `xdg-utils` and substituting store paths in --- no dice. I tried removing the code path that calls LaTeX altogether --- still nothing. I can confirm the hang when running the doctest manually, and it looks like any `system` call in Singular is faulty... I need to investigate further, and I'll try upgrading to 4.4.0 to see if that makes a difference.

**Sympow** Still haven't fixed it; I added in the checks from Sage's `spkg-check.in`, but I frankly have no idea how to fix the error (or even how to make sense of what's going wrong). Sage doctests pass, so I'm inclined to call this "good enough" for hopefully marking sage as unbroken, but it would be nice to figure out if/how this can be put to rest. (There's also a newer version, doesn't fix the problem though).

(I'm also happy to spin some of these off into a 10.4 upgrade PR)
