From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: update on 2025-04-04
Date: Mon, 14 Apr 2025 22:10:21 +0000
Message-ID: <396080.c2803160645@nixpkgs.nixlore.dev>
In-Reply-To: <396080@nixpkgs.nixlore.dev>
References: <396080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396080#issuecomment-2803160645
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @khaneliman
> 
> > Yeah, something is going on with ocamllex and fetching for macos... it's also not consistent, since we've seen it before and nixpkgs-review didn't catch it either.
> 
> I have the very same issue with coc.nvim since the commit [bac4857](https://github.com/NixOS/nixpkgs/commit/bac4857abe1789c4399600c90a488b813fdff2c1).
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/gy2ql8l84bljm5f5ql50ps2z3vc1b9r9-source.drv':
>          specified: sha256-oFU4EMBrAckId2PbHpLPI82zQqNhXaddUTY+DcJGerM=
>             got:    sha256-5CR0sT568EIag16HHUSCBZ9TTvNYG+/+LV5TsYVuqHI=
> ```
> 
> It seems like since this PR, the hash stored in this file don't match what is fetched. It may be worth nothing, coc.nvim is the only package I pull from nixpkgs unstable's vimplugins. Others plugins may be affected.

This one is even weirder
```
diff -r /nix/store/linux-source /nix/store/darwin-source
Only in /nix/store/linux-source: README.md
```

EDIT: nope, this is the same problem as what was fixed here
![image](https://github.com/user-attachments/assets/cfbd9951-045a-4b73-91cf-2df90c9d3acc)

EDIT2: https://github.com/neoclide/coc.nvim/issues/5314
