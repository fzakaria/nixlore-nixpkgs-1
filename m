From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim: enable autoconfigure by default
Date: Sun, 19 Jan 2025 12:45:31 +0000
Message-ID: <374653.c2600845432@nixpkgs.nixlore.dev>
In-Reply-To: <374653@nixpkgs.nixlore.dev>
References: <374653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374653#issuecomment-2600845432
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like the manual https://nixos.org/manual/nixpkgs/unstable/#neovim-custom-configuration was not updated yet with https://github.com/NixOS/nixpkgs/pull/373805 but it already has the required section I've mentioned in the commit messages.

I've been using both of these values set to true with a few local overrides and it looks fine. It should provide a better usability of neovim out of the box. I am notably looking forwards to provide a [rocks.nvim ](https://github.com/nvim-neorocks/rocks.nvim/) that works out of the box.

One of the goal of `autowrapRuntimeDeps` with  `runtimeDeps` to a plugin is to avoid patching the plugin with paths in the nix store. Beware that until vim provides a similar option we should keep patching the vim plugins so the change of autowrapRuntimeDeps should only affect neovim plugins. 

Ready for me.
