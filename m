From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teto/haskell tools nvim enable tests
Date: Sat, 06 Apr 2024 18:07:36 +0000
Message-ID: <302147.c2041155375@nixpkgs.nixlore.dev>
In-Reply-To: <302147@nixpkgs.nixlore.dev>
References: <302147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302147#issuecomment-2041155375
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it should be nice if we could just run luarocks test for all lua packages.

I think there will still be quite a few neovim plugins that use plenary or something else, but it should be possible to run it automatically if there's a `.busted` file.

> Adding a .busted file that sets lua=nlua might be enough?

That night work, if `nlua` is added to the rockspec's `test_dependencies`. I'll try it out in haskell-tools later.
On the Nix side, we would have to modify luarocks-nix to add `test_dependencies` to the `nativeCheckInputs`.
