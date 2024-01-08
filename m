From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-channel: do not set empty nix-path when disabling channels
Date: Mon, 08 Jan 2024 11:16:57 +0000
Message-ID: <273170.c1880808849@nixpkgs.nixlore.dev>
In-Reply-To: <273170@nixpkgs.nixlore.dev>
References: <273170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273170#issuecomment-1880808849
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, I suppose we could apply this change

Or maybe not, because of `nix-shell --pure`, which unsets `NIX_PATH`, among almost everything.
Ironic.

```console
$ export NIX_PATH=test=$PWD

$ nix-shell --pure -I nixpkgs=. -p hello --run 'env | grep NIX_PATH'

$
```
