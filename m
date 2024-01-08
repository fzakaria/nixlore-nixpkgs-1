From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-channel: do not set empty nix-path when disabling channels
Date: Mon, 08 Jan 2024 16:35:03 +0000
Message-ID: <273170.c1881430251@nixpkgs.nixlore.dev>
In-Reply-To: <273170@nixpkgs.nixlore.dev>
References: <273170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273170#issuecomment-1881430251
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or maybe not, because of `nix-shell --pure`, which unsets `NIX_PATH`, among almost everything. Ironic.
> 
> $ export NIX_PATH=test=$PWD
> 
> $ nix-shell --pure -I nixpkgs=. -p hello --run 'env | grep NIX_PATH'

I don't think this matter. `--pure` is an explicit way to mimic Nix's sandbox-ed building environment, which of course unset as much as possible from your shell environment. As a module option, it's configuring the default shell environment, and it cannot forbid user or program from changing it to another way.
Also that, if you are really running `nix` in a `nix-shell`, I'd assume you are debugging a builder which calls `nix`, it's problematic anyway due to not-so-good isolation. It's the last thing to consider that whether outer configuration takes effect on the inner Nix.
