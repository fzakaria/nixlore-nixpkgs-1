From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapNeovimUnstable: configure plugins via lua code instead of vimL
Date: Sat, 21 Mar 2026 22:34:35 +0000
Message-ID: <402968.c4104662181@nixpkgs.nixlore.dev>
In-Reply-To: <402968@nixpkgs.nixlore.dev>
References: <402968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402968#issuecomment-4104662181
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be quite straightforward to add per-plugin lua config now. We just need one extra option in `pluginWithConfigType`.

Now in terms of design do we add a `luaConfig` option (plugin could have both viml and lua config, which I find werid) or do we do it home-manager style ie, we add a "type" field that tells what language in `config` is (see [nix-community/home-manager@4aeef19/modules/programs/neovim.nix#L249](https://github.com/nix-community/home-manager/blob/4aeef1941f862fe3a70d1b8264b4e289358c2325/modules/programs/neovim.nix#L249) ).
It was done like this in HM to support different config types like fennel/teal/vim/lua. In practice I always set lua and I dont know if anyone has been using it for teal or fennel. So maybe it's overkill.
Suggestions welcome.
