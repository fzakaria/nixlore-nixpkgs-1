From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] make-derivation.nix: lib.warn if drv.__spliced missing
Date: Wed, 25 Oct 2023 05:49:01 +0000
Message-ID: <263082.rc1371184168@nixpkgs.nixlore.dev>
In-Reply-To: <263082.patch.8891c0a74a4c@nixpkgs.nixlore.dev>
References: <263082@nixpkgs.nixlore.dev> <263082.patch.8891c0a74a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263082#discussion_r1371184168
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -1,3 +1,49 @@
> [...]
> +          "libcxx"
> +          "libcxxabi"
> +
> +          # shame on you, embedded ARM!
> +          "arm-none-eabi-stage-final-gcc-wrapper"
> +
> +          # other shameful derivations
> +          "mcfgthreads"

```suggestion
          # has overrides which discard splicing
          # improvement: convert makeScope to makeScopeWithSplicing' and don't use `with self`, instead use `callPackage`
          # may not fix it but it'll improve the set
          # https://github.com/NixOS/nixpkgs/blob/53aa767c849b159cdb8c59dce4a5a44f167fc31b/pkgs/os-specific/windows/default.nix#L20
          "mcfgthreads"
```
