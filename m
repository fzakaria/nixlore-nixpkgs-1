From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.agitator-nvim: init at 2024-03-17
Date: Sat, 18 Jan 2025 00:21:15 +0000
Message-ID: <322762.c2599407096@nixpkgs.nixlore.dev>
In-Reply-To: <322762@nixpkgs.nixlore.dev>
References: <322762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322762#issuecomment-2599407096
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it has a couple dependencies:
 - Telescope-nvim
 - plenary-nvim

Could you add this to vim [overrides.nix](https://github.com/nixos/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/overrides.nix#L145-L145)
```nix
agitator-nvim = super.agitator-nvim.overrideAttrs {
  dependencies = with self; [
     telescope-nvim
     plenary-nvim
  ];
};
