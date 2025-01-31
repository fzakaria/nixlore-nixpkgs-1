From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Fri, 31 Jan 2025 06:41:43 +0000
Message-ID: <370750.c2626422091@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2626422091
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nss` broke, but only on Darwin:
> 
> ```
> ERROR: noBrokenSymlinks: the symlink /nix/store/yfxk9wny45w8nx9dvvhhynwa56r9hylc-nss-3.101.2/lib/libnssckbi.so points to a missing target /nix/store/v2jfvmlzqkdpwhcwlfvgx9358g96pby1-p11-kit-0.25.5/lib/pkcs11/p11-kit-trust.so
> ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
> ```
> 
> https://hydra.nixos.org/build/287026264

I built pk11 on `aarch64-darwin` and all I see is:

```console
% ls ./result/lib/pkcs11 
p11-kit-client.so	p11-kit-trust.dylib
```

any idea if that's to be expected?
