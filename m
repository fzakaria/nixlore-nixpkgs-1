From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.huggingface-hub: 0.19.4 -> 0.20.2, python311Packages.transformers: 4.36.1 -> 4.36.2
Date: Thu, 14 Dec 2023 23:04:18 +0000
Message-ID: <273538.c1856895396@nixpkgs.nixlore.dev>
In-Reply-To: <273538@nixpkgs.nixlore.dev>
References: <273538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273538#issuecomment-1856895396
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, bumping `gradio` requires `pydantic` v2.0+, which is only on the `python-updates` branch:

https://github.com/NixOS/nixpkgs/blob/99d03a47ad68969fcaca58a72aa5c3c6d42906bc/pkgs/development/python-modules/pydantic/default.nix#L28-L29

It seems huggingface-hub is also already bumped on `python-updates`:

https://github.com/NixOS/nixpkgs/blob/99d03a47ad68969fcaca58a72aa5c3c6d42906bc/pkgs/development/python-modules/huggingface-hub/default.nix#L15-L16

I tried rebasing this PR to python-updates and bump gradio, but it seems the branch is currently failing eval deep inside `imageio`:

```
error: The ‘env’ attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping: NIX_CFLAGS_COMPILE
```

Consider [retargeting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) the `transformers` bump to `python-updates`.
