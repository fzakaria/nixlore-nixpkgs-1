From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mstflint: 4.17 -> 4.26
Date: Thu, 26 Oct 2023 15:43:25 +0000
Message-ID: <263149.rc1373382812@nixpkgs.nixlore.dev>
In-Reply-To: <263149.rc1373236252@nixpkgs.nixlore.dev>
References: <263149@nixpkgs.nixlore.dev> <263149.rc1373236252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263149#discussion_r1373382812
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mstflint/default.nix b/pkgs/tools/misc/mstflint/default.nix
> @@ -4,23 +4,84 @@
> [...]
>      zlib
> +    libxml2
> +    openssl
> +  ] ++ lib.optional (!minimalBuild) [
> +    boost.dev
> +    curl.dev
> +    expat.dev
> +    xz.dev

> Weird, I would expect splicing to happen here. Maybe @Artturin can chime in here.

Splicing is not relevant here (or in any non-cross case currently)

The dev output selection is done in stdenv https://github.com/NixOS/nixpkgs/blob/ed605168c0b9529d6f052e8fb3fef3607db4f879/pkgs/stdenv/generic/make-derivation.nix#L249

The issue here is that `lib.optional` is used instead of `lib.optionals`

```
nix-repl> mstflint.buildInputs
[ «derivation /nix/store/y2ckb58lw8lpy9cgidlvqx7yhsk6l2ga-libibmad-1.3.13.drv» «derivation /nix/store/mlg49kdfzri70jjl8vnkk8kjfjpf9yam-zlib-1.3.drv» «derivation /nix/store/lblpmc78zda6xf0pnkd534x1lsgaqcxy-libxml2-2.11.5.drv» «derivation /nix/store/f6ry6jbzhfbgqq3hs9fl9b4df7qjyy23-openssl-3.0.11.drv» [ ... ] ]
```

vs
```
nix-repl> mstflint.buildInputs
[ «derivation /nix/store/y2ckb58lw8lpy9cgidlvqx7yhsk6l2ga-libibmad-1.3.13.drv» «derivation /nix/store/mlg49kdfzri70jjl8vnkk8kjfjpf9yam-zlib-1.3.drv» «derivation /nix/store/lblpmc78zda6xf0pnkd534x1lsgaqcxy-libxml2-2.11.5.drv» «derivation /nix/store/f6ry6jbzhfbgqq3hs9fl9b4df7qjyy23-openssl-3.0.11.drv» «derivation /nix/store/mpnldpfhn7sbr1rrz8kpn25d72v62fvk-boost-1.81.0.drv» «derivation /nix/store/4hjpj9n6jlvi2wi6w5wnh997r9qhf912-curl-8.4.0.drv» «derivation /nix/store/6jmg7rbfv6hvpszjv69i01dkbz9y6rrv-expat-2.5.0.drv» «derivation /nix/store/arapifn6rarkgs04zxkpffv7q2yf55vl-xz-5.4.4.drv» «derivation /nix/store/45cxblcr9hhi2k75y8m0mr80y5vbkpj1-python3-3.11.5.drv» ]
```
