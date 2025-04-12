From: "ithinuel" <ithinuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: update on 2025-04-04
Date: Sat, 12 Apr 2025 05:18:14 +0000
Message-ID: <396080.c2798496523@nixpkgs.nixlore.dev>
In-Reply-To: <396080@nixpkgs.nixlore.dev>
References: <396080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396080#issuecomment-2798496523
X-GitHub-Login: ithinuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khaneliman 

> Yeah, something is going on with ocamllex and fetching for macos... it's also not consistent, since we've seen it before and nixpkgs-review didn't catch it either.

I have the very same issue with coc.nvim since the commit bac4857abe1789c4399600c90a488b813fdff2c1.

```
error: hash mismatch in fixed-output derivation '/nix/store/gy2ql8l84bljm5f5ql50ps2z3vc1b9r9-source.drv':
         specified: sha256-oFU4EMBrAckId2PbHpLPI82zQqNhXaddUTY+DcJGerM=
            got:    sha256-5CR0sT568EIag16HHUSCBZ9TTvNYG+/+LV5TsYVuqHI=
```

It seems like since this PR, the hash stored in this file don't match what is fetched.
It may be worth nothing, coc.nvim is the only package I pull from nixpkgs unstable's vimplugins. Others plugins may be affected.
