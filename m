From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: don't set -march for overridden target
Date: Thu, 29 Feb 2024 08:46:04 +0000
Message-ID: <291901.c1970670895@nixpkgs.nixlore.dev>
In-Reply-To: <291901@nixpkgs.nixlore.dev>
References: <291901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291901#issuecomment-1970670895
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked out this PR and was able to build` jq` on `aarch64-darwin`:

```
ivan@laptop: ~/projects/nixpkgs on clang-march
$ nix-env --install --attr nixpkgs.jq
installing 'jq-1.7.1'
these 618 derivations will be built:
...
```

It's currently most of the way through:

```
$ nix-env --install --attr nixpkgs.jq --dry-run 2>&1 | head -n20
(dry run; not doing anything)
installing 'jq-1.7.1'
these 227 derivations will be built:
  /nix/store/v0k0a2q75cp09vzgxlf9ljdy62i4xbgm-llvm-16.0.6.drv
  /nix/store/jsmvqy75x060r9wwvik66gdzkiwfxgjq-clang-at-least-16-LLVMgold-path.patch.drv
  /nix/store/sk7czh1y2811h6acpa1xkka5g1p4ljx2-clang-16.0.6.drv
  /nix/store/9r2j8lngs0qhimj5hpaybml8qhhwd76z-bootstrap-stage4-clang-wrapper-16.0.6.drv
  /nix/store/1bfi7f39j73i2xfnimygfj6syagxb021-bootstrap-stage4-stdenv-darwin.drv
  /nix/store/0482ggy373hc1z9rhsmf1l98idrh1jga-pcre2-10.42.drv
  /nix/store/sdjk4kh0d7jfhmvwgjppmzl5f9bvf9j3-python3-3.11.7.drv
  /nix/store/g0sbk2vwfan7idkiszzhgqd9zmn7nr48-python3.11-bootstrap-flit-core-3.9.0.drv
  /nix/store/hib9phkaann70xi1i0whbcj5c7hcrpfj-python3.11-bootstrap-installer-0.7.0.drv
  /nix/store/62kcxs66n1fwrrnx5q66z2ynq84n0yxj-python3.11-bootstrap-packaging-23.2.drv
  /nix/store/299mwim0n0dydjfvjd4da9xqacbc1hsq-python-runtime-deps-check-hook.sh.drv
  /nix/store/1cakc97i4ldrb5zlbvh36y6jrs7vwd73-python3.11-bootstrap-packaging-23.2.drv
  /nix/store/d794wp8q6c7pz9nac75h68a0p87nz8m0-python3.11-bootstrap-tomli-2.0.1.drv
  /nix/store/gmm4167l7d08if6xv8n15myphpfix6li-python3.11-bootstrap-pyproject-hooks-1.0.0.drv
  /nix/store/7s27hxsxbzjlywqzab16lj7psdbzl7vj-python3.11-bootstrap-build-1.0.3.drv
  /nix/store/glnv4j89kw8kp2fib1x0fbc68mqya32s-pypa-build-hook.sh.drv
  /nix/store/hhgcvawjp0xq2xpkjpm68l05g7bbn12g-pypa-install-hook.drv
```

Do you have a more specific test in mind?
