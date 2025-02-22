From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: qt6.qttools
Date: Sat, 22 Feb 2025 17:58:54 +0000
Message-ID: <383932.c2676329184@nixpkgs.nixlore.dev>
In-Reply-To: <383932@nixpkgs.nixlore.dev>
References: <383932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383932#issuecomment-2676329184
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce:
```nix
error: derivation '/nix/store/97k1xmaicja87srnwc79jl7jsjsx3bv2-qttools-6.8.2.drv' may not be deterministic: output '/nix/store/fhix2b07d6m1qzxsxxv4lx28cxvikyni-qttools-6.8.2' differs from '/nix/store/fhix2b07d6m1qzxsxxv4lx28cxvikyni-qttools-6.8.2.check'
```
Command: ```nix-build '<nixpkgs>' -A qt6.qttools && nix-build '<nixpkgs>' -A qt6.qttools --check --keep-failed```
My whole system config: https://github.com/hakan-demirli/dotfiles/tree/a9bfb514707547cae0d84915e9fee562f6c2a9eb
