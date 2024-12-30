From: "ethangillengg" <ethangillengg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim-unwrapped
Date: Mon, 30 Dec 2024 15:30:25 +0000
Message-ID: <366245.c2565626968@nixpkgs.nixlore.dev>
In-Reply-To: <366245@nixpkgs.nixlore.dev>
References: <366245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366245#issuecomment-2565626968
X-GitHub-Login: ethangillengg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie I took a look into this, and I think this may be a result of an overlay recommended for extensions like [`molten-nvim`](https://github.com/benlubas/molten-nvim/blob/main/docs/NixOS.md#vanilla-nixos--lazynvim) or [`image.nvim`](https://github.com/3rd/image.nvim), although they don't seem to recommend using the `version` attribute. Here is what I had in my NixOS config for neovim:

```nix
nixpkgs.overlays = [
  (_: super: {
    neovim-custom =
      pkgs.wrapNeovimUnstable
      (super.neovim-unwrapped.overrideAttrs (oldAttrs: {
        version = "master";
        buildInputs = oldAttrs.buildInputs ++ [super.tree-sitter];
      }))
      config;
  })
];
```

I just removed the whole overlay (since I don't use the extensions anymore), and that fixed my build.

Maybe just removing the `version` attribute will work too?
