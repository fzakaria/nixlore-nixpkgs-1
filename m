From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Avoid top-level `with ...;` in `pkgs/development/haskell-modules`
Date: Sun, 31 Mar 2024 18:58:25 +0000
Message-ID: <299015.c2028875776@nixpkgs.nixlore.dev>
In-Reply-To: <299015@nixpkgs.nixlore.dev>
References: <299015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299015#issuecomment-2028875776
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really see the benefit. If you've ever looked at the file, it is pretty clear that special functions are in scope that are documented e.g. in the nixpkgs manual (at last!). Maintaining explicit import lists is annoying, prevents overrides from being copied between the files without any problems and will probably lead to merge conflicts. Eliminating the `with` also doesn't make it any clearer where the functions are coming from since `haskellLib` is a fake name that doesn't correspond to any attributes.

> Another pro of `inherit`: tiny performance improvement over attribute selection.

It makes no difference.

```console
$ hyperfine -L r 3f7b7fa16cfce9768c0f6cbdf88fb4291c3ac633,5e5b589095c19b46923a72d5f05a0d419bcd4616 --setup 'git checkout {r}' "nix-env -qaP -f . -A haskellPackages --out-path"
Benchmark 1: nix-env -qaP -f . -A haskellPackages --out-path (r = 3f7b7fa16cfce9768c0f6cbdf88fb4291c3ac633)
  Time (mean ± σ):     17.906 s ±  0.078 s    [User: 16.968 s, System: 0.930 s]
  Range (min … max):   17.790 s … 18.027 s    10 runs
 
Benchmark 2: nix-env -qaP -f . -A haskellPackages --out-path (r = 5e5b589095c19b46923a72d5f05a0d419bcd4616)
  Time (mean ± σ):     17.977 s ±  0.090 s    [User: 17.049 s, System: 0.920 s]
  Range (min … max):   17.837 s … 18.120 s    10 runs
 
Summary
  nix-env -qaP -f . -A haskellPackages --out-path (r = 3f7b7fa16cfce9768c0f6cbdf88fb4291c3ac633) ran
    1.00 ± 0.01 times faster than nix-env -qaP -f . -A haskellPackages --out-path (r = 5e5b589095c19b46923a72d5f05a0d419bcd4616)
```
