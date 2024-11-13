From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimUtils: plugins shouldn't be overrided by dependencies
Date: Wed, 13 Nov 2024 19:39:05 +0000
Message-ID: <355680.c2474579179@nixpkgs.nixlore.dev>
In-Reply-To: <355680@nixpkgs.nixlore.dev>
References: <355680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355680#issuecomment-2474579179
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh it is probably because orgmode specifies dependencies wrongly 

https://github.com/NixOS/nixpkgs/blob/eddc58aebd2a2f232e76df9c64faa4d884acd1ea/pkgs/applications/editors/vim/plugins/overrides.nix#L1807

It should be
```nix
orgmode = super.orgmode.overrideAttrs {
  dependencies = with self; [
    nvim-treesitter
    nvim-treesitter-parsers.org
  ];
  nvimRequireCheck = "orgmode";
};
```

But this PR is much better and maintainable fix! Will test it when will have opportunity (==please wait for my review before merging)
