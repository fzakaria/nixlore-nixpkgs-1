From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Contributors for catppucin, why cant you just agree on a default across packages?
Date: Mon, 25 Mar 2024 14:46:12 +0000
Message-ID: <298926.c2018172243@nixpkgs.nixlore.dev>
In-Reply-To: <298926@nixpkgs.nixlore.dev>
References: <298926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298926#issuecomment-2018172243
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It did take me several rebuilds to catch all the 'gotchas' with the catppuccin packages when I first made my config. Here's a sample config:

``` nix
(catppuccin-gtk.override {
  size = "standard";
  accents = [ "sky" ];
  variant = "mocha";
  tweaks = [ "rimless" ];
})
(catppuccin-kde.override {
  accents = [ "sky" ];
  flavour = [ "mocha" ];
})
(catppuccin-kvantum.override {
  variant = "Mocha";
  accent = "Sky";
})
(catppuccin-papirus-folders.override {
  accent = "sky";
  flavor = "mocha";
})
(catppuccin-plymouth.override {
  variant = [ "mocha" ];
})
```

Notice singular 'accent' vs. plural 'accents', spelling 'flavor' and 'flavour', terms 'variant' vs. 'flavor',  And how some values are lists or just strings. In my opinion, it should be all singular with terms and spelling being 'flavor' and 'accent'. Is it considered bad nix form to have lists even if only one value is correct? Just for the ease of config use. As for the capitalization, whatever upstream is doing now is ideal (hopefully lowercase!)
