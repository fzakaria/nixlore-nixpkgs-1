From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tree-sitter: 0.25.4 -> 0.25.6, update grammars
Date: Mon, 30 Jun 2025 18:19:11 +0000
Message-ID: <414233.c3020253385@nixpkgs.nixlore.dev>
In-Reply-To: <414233@nixpkgs.nixlore.dev>
References: <414233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414233#issuecomment-3020253385
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says `b0ca5ddc9916f66d40648f20757ed7f56b33d501` `tree-sitter: 0.25.4 -> 0.25.6` broke hash checks in `staging` as:

```
$ nix build nixpkgs/staging#tree-sitter -L
...
tree-sitter> Fetching https://crates.io/api/v1/crates/yoke-derive/0.7.5/download -> tarballs/yoke-derive-0.7.5.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/dxyarsk54pxzjfkv2wwbmcng4zz2yy41-tree-sitter-0.25.6-vendor-staging.drv':
         specified: sha256-/KCvLsbb6DullLpRoSYbxtSsm/TMc6o0Y/QmK6BN748=
            got:    sha256-sGh16M7cbT5ct1sT2FcUUoIQFcoOftTuQ0aSCjtkTEs=
```
