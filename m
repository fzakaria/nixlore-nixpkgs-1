From: "max-ishere" <max-ishere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Contributors for catppucin, why cant you just agree on a default across packages?
Date: Tue, 26 Mar 2024 12:40:47 +0000
Message-ID: <298926.c2020324580@nixpkgs.nixlore.dev>
In-Reply-To: <298926@nixpkgs.nixlore.dev>
References: <298926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298926#issuecomment-2020324580
X-GitHub-Login: max-ishere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad for the positive response. Personally what I think has to be done is in the following releases all packaged catppuccin should agree on some one default so if you don't provide overrides you get a consistent theme. Those who want a specific style will probably have that specified in their config, so I dont think it matters which combo of flavor and accent is chosen.

As for the casing, etc here's what I think should be done:

1. Does it really matter if the word is lowercase or uppercase? Can we just somehow lowercase it before it goes into the enum?
1. The keys such as flavor and accent should be standardized.

Ideally it would be nice to just do this everywhere:

```nix
(catppuccin-papirus-folders.override {
  inherit (config.myconfig.colors.catppuccin) accent flavor;
})
```

-----

I dont think nixpkgs should have like a global catppuccin defaults key... but that would work too:

```nix
config = {
  colorscheme.catppuccin = {
    accent = "blue";
    flavor = "frappe";
  };
};
```

I dont expect that to ever merge tho...
